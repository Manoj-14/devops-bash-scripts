#!/bin/bash

echo "############### Github Intrgeation to get issues of Repo #################"

set -e

apiUrl="https://api.github.com"

username=$1
reponame=$2

token=$TOKEN

function helper {
    min_cmd_args=2
    if ( $# -ne $min_cmd_args)
    then
        echo "Please run with 2 args"
    fi
}

function github_api_get {
    local endpoint=$1
    local url="${apiUrl}/${endpoint}"

    curl -s -u "${username}:${token}" $url
}

function list_issues_in_repo_with_read_access {
    local endpoint="repos/${username}/${reponame}/issues"
    issues=$(github_api_get "$endpoint")

    if [ -z "$issues" ] ; then
        echo "no issues found in repo ${username}/${reponame}"
    else
        echo "issues in repo ${username}/${reponame} are"
        echo "$issues" | jq -r '.[].title'
    fi
}

list_issues_in_repo_with_read_access > "${username}-${reponame}-issues"