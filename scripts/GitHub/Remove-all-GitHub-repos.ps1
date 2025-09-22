
# This script will delete all repositories for the specified GitHub user.

# Ensure you are logged in to GitHub CLI and have the delete permission for the repositories.
# gh auth login
# gh auth refresh -s delete_repo

# Prompt for GitHub username
$githubUsername = Read-Host "Enter your GitHub username"

# Fetch repository list using GitHub CLI
$reposJson = gh repo list $githubUsername --limit 1000 --json nameWithOwner

# Convert JSON and extract repository names
$repos = ($reposJson | ConvertFrom-Json)

# Loop through and delete each repository
foreach ($repo in $repos) {
    $repoName = $repo.nameWithOwner
    Write-Host "Deleting $repoName"
    gh repo delete $repoName --yes
}
