#!/usr/bin/env bash

source "${HOME}/.dotf/itv"
source "${HOME}/.dotf/functions"

start=$(date +%s)
base=${PWD}
nDir=$(ls -1d */ | wc -l)
for dir in */; do
  dir=${dir%/}
  if [[ ${dir} == "plans" ]]; then continue; fi
  dest=${base}/${dir}
  printf "%(%d-%m-%Y %H:%M:%S)T > =============================================== [%d] %s\n" -1 "${nDir}" "${dir}"
  # shellcheck disable=SC2164
  cd "${dest}"
  d plan
  printf "\n\n\n\n"
  nDir=$((nDir - 1))
  loadingBar 3 nl
done
# shellcheck disable=SC2164
cd "${base}"

now=$(date +%s)
echo "${0} Executed in $((now - start)) seconds"
