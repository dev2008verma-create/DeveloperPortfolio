
# API Interaction Summary

## 1. What is a REST API?

A REST API is a way for different software applications
to communicate with each other over the internet using
HTTP requests. It allows users to request, send, and
receive data from a server in a structured format such
as JSON.

## 2. HTTP Status Codes

- 200 OK: The request was successful and the server
  returned the requested information.
- 404 Not Found: The requested resource does not exist
  on the server.

## 3. GitHub API

I used the GitHub REST API to fetch my public GitHub
profile information.

API endpoint:
https://api.github.com/users/dev2008verma-create

The response was saved in github_profile.json.

## 4. JSONPlaceholder API

I used the JSONPlaceholder API to fetch sample posts.

API endpoint:
https://jsonplaceholder.typicode.com/posts

The response was saved in sample_posts.json.

## 5. jq Filter Explanation

Filter used:

jq '{name:.name, repos:.public_repos,
followers:.followers, joined:.created_at}'

- name: Extracts the GitHub display name.
- repos: Extracts the total number of public repositories.
- followers: Extracts the follower count.
- joined: Extracts the account creation date.

The dot notation is used to access specific JSON fields.

## 6. Conclusion

Through this activity, I learned how to fetch data
from REST APIs using curl, save JSON responses, and
extract useful information using jq.
