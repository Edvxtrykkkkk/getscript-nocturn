# ScriptBlox | Nocturn

A Luau UI for searching, saving and running [ScriptBlox](https://scriptblox.com) scripts in a Roblox executor.

## Features

- Trending and latest scripts
- Search with filters, pagination and history
- Run, edit and copy scripts
- Favorites and run history
- JSON view with copy and download
- Resizable panel

## GetScript

`Scriptblox.lua` in your executor's then run:

```lua
loadstring(readfile("Scriptblox.lua"))()
```

## Storage

```text
Chasse-Scriptblox/
├── Favorite/               # saved scripts, one .json each
├── game_image/             # image cache, cleared on close
├── image/                  # image cache, cleared on close
├── history.json            # search history (max 20)
├── run_history.json        # executed scripts (max 20)
├── scriptblox_data1.json   # downloads (data1, data2, ...)
└── logo.png
```

## API

Base URL: `https://scriptblox.com` ([official docs](https://docs.scriptblox.com/docs/introduction))

```http
GET /api/script/fetch?page=1&max=10
GET /api/script/search?q=aimbot&page=1&max=10
GET /api/script/trending
GET /api/script/{slug}
```

| Function | Used for |
| --- | --- |
| `request` | API calls (required) |
| `clip` | Copy buttons |
| `gethui`, `protect` | Hiding the GUI (optional) |
| `writefile`, `readfile`, `isfile` | Favorites, history, downloads |
| `isfolder`, `makefolder`, `listfiles` | Storage folders |
| `delfile`, `delfolder` | Removing favorites and cache |
| `getcustomasset` | Images and logo |

| Parameter | Values |
| --- | --- |
| `q` | search keyword |
| `page` | page number |
| `max` | 1–20 |
| `mode` | `free`, `paid` |
| `verified`, `key`, `universal`, `patched` | `1`, `0` |
| `strict` | `true`, `false` |
| `sortBy` | `updatedAt`, `createdAt`, `views`, `likeCount`, `dislikeCount`, `accuracy` (search only) |
| `order` | `asc`, `desc` |

## JSON Output

Shown in the **Data** tab. Values below are placeholders.

### Search

Also used by Trending, Latest, Favorite and History, with `view` set to `trending`, `latest`, `favorite` or `history`.

```json
{
  "success": true,
  "author": "Nocturn",
  "creator": "Nocturn",
  "data": {
    "query": "example",
    "page": 1,
    "total_pages": 12,
    "total": 1,
    "scripts": [
      {
        "id": "0123456789abcdef01234567",
        "title": "Example Script",
        "slug": "example-script-12345",
        "game": "Example Game",
        "game_id": 123456789,
        "game_image": "https://scriptblox.com/images/script/example.png",
        "image": "https://scriptblox.com/images/script/example.png",
        "verified": true,
        "key": false,
        "views": 1500,
        "likes": 20,
        "dislikes": 1,
        "script_type": "free",
        "is_universal": false,
        "is_hub": false,
        "is_patched": false,
        "script": "print('hello')",
        "features": "",
        "tags": [
          {
            "name": "example"
          }
        ],
        "key_link": null,
        "discord": null,
        "visibility": "public",
        "created_at": "2026-01-01T00:00:00.000Z",
        "last_bump": "2026-01-02T00:00:00.000Z",
        "matched": [],
        "owner": {
          "verified": false,
          "username": "example_user",
          "profile_picture": "https://scriptblox.com/images/profile/example.png"
        }
      }
    ],
    "view": "search"
  }
}
```

### Home

`latest` and `trending` hold script objects like the one above. Script details are not fetched here, so `owner`, `key_link` and `discord` are `null`.

```json
{
  "success": true,
  "author": "Nocturn",
  "creator": "Nocturn",
  "data": {
    "latest": [],
    "trending": [],
    "view": "home"
  }
}
```

### Trending Games

```json
{
  "success": true,
  "author": "Nocturn",
  "creator": "Nocturn",
  "data": {
    "total": 1,
    "games": [
      {
        "count": 3,
        "image": "https://scriptblox.com/images/script/example.png",
        "name": "Example Game"
      }
    ],
    "view": "games"
  }
}
```
