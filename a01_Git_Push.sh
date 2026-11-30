#!/bin/bash

git status
git add .
git commit -m "script upgraded"
git push --set-upstream origin dev

# git status
# git add b23_Deploying_Files_in_Managed_Hosts/a04_lineinfile_Module.yml
# git commit -m "Playbooks added in order to Add a line to a file"
# git push --set-upstream origin dev

