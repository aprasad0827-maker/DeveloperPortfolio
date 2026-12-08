# REST API Interaction Summary

**Student:** Aayush Prasad (Roll No: 2601730344)  
**Endpoints Tested:**
- `https://api.github.com/users/aprasad0827-maker` → saved to [`github_profile.json`](./github_profile.json)
- `https://jsonplaceholder.typicode.com/posts` → saved to [`sample_posts.json`](./sample_posts.json)

---

## 1. What is a REST API?

A REST (Representational State Transfer) API is a standardized way for client applications (such as a terminal script, browser, or mobile app) to communicate with a web server over HTTP. Clients send requests to resource URLs using standard methods like `GET`, `POST`, `PUT`, and `DELETE`, and the server responds with structured data—most commonly JSON—along with an HTTP status code indicating the result. This stateless, uniform interface allows different programming languages and platforms to exchange data reliably.

---

## 2. HTTP Status Codes

| Status Code | Meaning | Explanation |
| :---: | :--- | :--- |
| **`200`** | **OK** | The request succeeded and the server returned the requested resource in the response body (observed on both the GitHub user endpoint and JSONPlaceholder `/posts` endpoint). |
| **`404`** | **Not Found** | The requested endpoint or resource does not exist on the server (for example, requesting a misspelled GitHub username or an invalid URL path). |

---

## 3. `jq` Filter Breakdown

Command executed on the saved GitHub API response:

```bash
cat API/github_profile.json | jq '{name:.name, repos:.public_repos, followers:.followers, joined:.created_at}'
```

### What Each Part Does

- **`{ ... }`**: Constructs a new, compact JSON object containing only the selected fields instead of printing the entire raw response.
- **`name:.name`**: Creates a key named `"name"` in the output and populates it with the value of the top-level `.name` field from `github_profile.json`.
- **`repos:.public_repos`**: Renames the `.public_repos` field from the API response to a shorter key `"repos"`.
- **`followers:.followers`**: Extracts the `.followers` count into the `"followers"` key.
- **`joined:.created_at`**: Maps the ISO-8601 account creation timestamp `.created_at` to a readable key `"joined"`.

### Observed Output

```json
{
  "name": null,
  "repos": 5,
  "followers": 0,
  "joined": "2026-11-23T17:24:15Z"
}
```

Additionally, running `cat API/sample_posts.json | jq length` counts the elements in the JSON array returned by JSONPlaceholder, outputting **`100`**.
