#!/bin/bash

#--------------------------------------------------------------------------------
function main()
{
    local branch="$(invoke::gitBranch)"

    # update (if needed) this project if we are on a developer branch
    if [[ ! $branch =~ HEAD|main|staging ]]; then
        [ "${JENKINS_URL:-}" ] || (invoke::update_dependent_files)   # only perform updates in local environment
    fi
    return 0
}

#--------------------------------------------------------------------------------

PGM_DIR="$(dirname "$(which "$0")")"

if [ -e invoke.bashlib ]; then
  source invoke.bashlib
elif [ -e ci/invoke.bashlib ]; then
  source ci/invoke.bashlib
elif [ "${PGM_DIR:-}" ] && [ -e "${PGM_DIR}/invoke.bashlib" ]; then
  source "${PGM_DIR}/invoke.bashlib"
else
  echo 'cannot execute this script from current directory'
  exit
fi
invoke::initialize

main "$@"
