#!/bin/bash
set -euo pipefail

RED="\033[0;31m"; GREEN="\033[0;32m"; YELLOW="\033[0;33m"; CYAN="\033[0;36m"; BOLD="\033[1m"; RESET="\033[0m"

export PATH="$HOME/bin:$HOME/google-cloud-sdk/bin:$PATH"

echo -e "${CYAN}Ensuring gcloud SDK components are up to date...${RESET}"
gcloud components update --quiet

echo -e "${BOLD}${CYAN}=== Pipeline: Detect Changes + Deploy DAGs + Run BQ SQL ===${RESET}"

# ======================================================================
# ENVIRONMENT RESOLUTION
# ======================================================================
TC_ENV="${DEPLOY_ENV:-auto}"
WORK_DIR="${TEAMCITY_BUILD_CHECKOUTDIR:-$(pwd)}"
BUILD_SCOPE="${BUILD_NUMBER:-local}"

if [[ "$TC_ENV" == "auto" ]]; then
    BRANCH="${BRANCH_NAME:-$(git -C "$WORK_DIR" rev-parse --abbrev-ref HEAD 2>/dev/null)}"
    BRANCH="${BRANCH#refs/heads/}"
    if [[ "$BRANCH" == "master" || "$BRANCH" == "main" || "$BRANCH" == "prod" ]]; then
        ENV_NAME="prod"
    else
        ENV_NAME="dev"
    fi
else
    ENV_NAME="$TC_ENV"
fi

if [[ "$ENV_NAME" == "prod" ]]; then
    GCP_PROJECT_ID="prj-drgfly-prod-sp-01"
else
    ENV_NAME="dev"
    GCP_PROJECT_ID="prj-drgfly-dev-sp-01"
fi

# Source root inside the shared repo (sources/oceania) - falls back to ./oceania
SOURCE_ROOT="${SOURCE_ROOT:-sources/oceania}"
[[ -d "$WORK_DIR/$SOURCE_ROOT" ]] || SOURCE_ROOT="oceania"

DAGS_DIR="${SOURCE_ROOT}/dags"
BQ_DIR="${SOURCE_ROOT}/bq"
SQL_RUNNER="${SOURCE_ROOT}/dags/gold/historical/utils/run_sql_bq.py"

COMPOSER_BUCKET="drgfly-${ENV_NAME}-euw2-composer-01"
DAGS_DEST="gs://${COMPOSER_BUCKET}/oceania/dags"
BQ_LOCATION="${BQ_LOCATION:-europe-west2}"

echo -e "${GREEN}Environment : $ENV_NAME${RESET}"
echo -e "${GREEN}Project     : $GCP_PROJECT_ID${RESET}"
echo -e "${GREEN}Source root : $SOURCE_ROOT${RESET}"
echo -e "${GREEN}DAGs dest   : $DAGS_DEST${RESET}"
echo -e "${GREEN}Build       : $BUILD_SCOPE${RESET}"

cd "$WORK_DIR"

# ======================================================================
# CHANGE DETECTION
# ======================================================================
echo -e "${BOLD}${CYAN}=== Step 1: Detect changed files ===${RESET}"

CHANGED_FILES=""
if [[ -n "${CHANGED_FILES_FILE:-}" && -s "${CHANGED_FILES_FILE}" ]]; then
    # TeamCity %teamcity.build.changedFiles.file% -> lines of "path:change_type:revision"
    # Deleted files are dropped; they cannot be copied or executed.
    CHANGED_FILES=$(grep -v ':REMOVED:' "$CHANGED_FILES_FILE" | cut -d: -f1 | sort -u || true)
    echo -e "${CYAN}Source: TeamCity changed-files list${RESET}"
elif git rev-parse HEAD~1 >/dev/null 2>&1; then
    CHANGED_FILES=$(git diff --name-only --diff-filter=d HEAD~1 HEAD | sort -u)
    echo -e "${CYAN}Source: git diff HEAD~1 HEAD${RESET}"
else
    CHANGED_FILES=$(git ls-files)
    echo -e "${YELLOW}No history available - treating every file as changed${RESET}"
fi

DAGS_CHANGED=false
if echo "$CHANGED_FILES" | grep -q "^${DAGS_DIR}/"; then
    DAGS_CHANGED=true
fi

# Unique list of SQL sub-directories (directory of each changed .sql file) under bq/
SQL_DIRS=$(echo "$CHANGED_FILES" \
    | grep "^${BQ_DIR}/.*\.sql$" \
    | xargs -r -n1 dirname \
    | sort -u || true)

echo -e "${GREEN}DAGs changed : $DAGS_CHANGED${RESET}"
if [[ -n "$SQL_DIRS" ]]; then
    echo -e "${GREEN}BQ SQL dirs changed:${RESET}"
    echo "$SQL_DIRS" | sed "s|^|    |"
else
    echo -e "${GREEN}BQ SQL dirs changed : none${RESET}"
fi

if [[ "$DAGS_CHANGED" == "false" && -z "$SQL_DIRS" ]]; then
    echo -e "${YELLOW}Nothing to deploy. Exiting.${RESET}"
    exit 0
fi

# ======================================================================
# DEPLOY DAGS TO COMPOSER BUCKET
# ======================================================================
if [[ "$DAGS_CHANGED" == "true" ]]; then
    echo -e "${BOLD}${CYAN}=== Step 2: Copy DAGs to Composer ===${RESET}"
    gcloud storage cp --recursive "${DAGS_DIR}" "${DAGS_DEST%/dags}/" \
        --project="$GCP_PROJECT_ID"
    echo -e "${GREEN}✔ DAGs copied to ${DAGS_DEST}${RESET}"
else
    echo -e "${YELLOW}Step 2 skipped: no changes under ${DAGS_DIR}${RESET}"
fi

# ======================================================================
# RUN CHANGED BQ SQL DIRECTORIES
# ======================================================================
if [[ -n "$SQL_DIRS" ]]; then
    echo -e "${BOLD}${CYAN}=== Step 3: Run BigQuery SQL ===${RESET}"
    FAILED=0
    while IFS= read -r SQL_DIR; do
        echo -e "${CYAN}Running SQL in ${SQL_DIR}...${RESET}"
        if python3 "$SQL_RUNNER" "$SQL_DIR" adc \
            --project "$GCP_PROJECT_ID" \
            --location "$BQ_LOCATION"; then
            echo -e "${GREEN}✔ ${SQL_DIR}${RESET}"
        else
            echo -e "${RED}✘ ${SQL_DIR} failed${RESET}"
            FAILED=1
        fi
    done <<< "$SQL_DIRS"

    if [[ "$FAILED" -ne 0 ]]; then
        echo -e "${RED}One or more BigQuery SQL directories failed.${RESET}"
        exit 1
    fi
else
    echo -e "${YELLOW}Step 3 skipped: no .sql changes under ${BQ_DIR}${RESET}"
fi

echo -e "${GREEN}✔ Pipeline complete.${RESET}"
