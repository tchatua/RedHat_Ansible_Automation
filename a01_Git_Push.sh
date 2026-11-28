#!/bin/bash

git status
git add .

git status
git commit -m "Git push script and Terraform CLI added"

git status
git push --set-upstream origin dev