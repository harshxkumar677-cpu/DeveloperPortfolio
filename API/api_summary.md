cat << 'EOF' > API/api_summary.md
# REST API Interaction Summary

## What is a REST API?

A REST (Representational State Transfer) API is a standardized interface that allows software applications to communicate over HTTP using standard methods such as `GET`, `POST`, `PUT`, and `DELETE`. Clients send requests to specific resource URLs (endpoints) and receive structured data—most commonly in JSON format—along with HTTP status codes indicating the result.

## HTTP Status Codes Observed

- **`200 OK`:** The request succeeded, and the server returned the requested resource (such as the GitHub user profile JSON or the JSONPlaceholder posts array) in the response body.
- **`404 Not Found`:** The server could not find the requested resource at the specified URL, typically due to a misspelled endpoint, a nonexistent username, or a deleted record.

## `jq` Filter Breakdown

Command used:
```bash
cat API/github_profile.json | jq '{name:.name, repos:.public_repos, followers:.followers, joined:.created_at}'
