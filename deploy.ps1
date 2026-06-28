# Deploy OMAR VATOORE MONOGRAM DESIGNS to GitHub Pages

# 1. Install Git if needed:
#    https://git-scm.com/download/win
# 2. Replace <your-username> with your GitHub username.
# 3. Create a GitHub repository named omar-vatoore-monogram-designs.

$repositoryUrl = 'https://github.com/<your-username>/omar-vatoore-monogram-designs.git'

Write-Host 'Deploying website to GitHub Pages...'

if (-not (Get-Command git -ErrorAction SilentlyContinue)) {
    Write-Error 'Git is not installed. Install Git and then run this script again.'
    exit 1
}

Set-Location -Path (Split-Path -Path $MyInvocation.MyCommand.Path -Parent)

git init
git add .
git commit -m 'Initial website setup'
git branch -M main

Write-Host "Setting remote origin to $repositoryUrl"
git remote add origin $repositoryUrl

git push -u origin main

Write-Host 'Website deployed locally to GitHub repository. Enable GitHub Pages in repository settings using the main branch and root folder.'
