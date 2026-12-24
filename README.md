<p align="center">
  <img src="https://files.catbox.moe/gb509k.png" alt="ScriptBlox preview" width="100%">
</p>

<h1 align="center">
  <img src="https://files.catbox.moe/i7a0eo.ico" alt="ScriptBlox logo" width="32" height="32">
  ScriptBlox - Nocturn
</h1>

<p align="center">
  <img src="https://img.shields.io/badge/Luau-00A2FF?style=flat-square&logo=lua&logoColor=white" alt="Luau">
  <img src="https://img.shields.io/badge/Platform-Roblox-232527?style=flat-square&logo=roblox&logoColor=white" alt="Platform: Roblox">
  <img src="https://img.shields.io/badge/Type-Executor%20UI-8B5CF6?style=flat-square" alt="Type: Executor UI">
  <img src="https://img.shields.io/badge/API-ScriptBlox-0078D7?style=flat-square" alt="API: ScriptBlox">
</p>

A Luau UI for searching, saving and running [ScriptBlox](https://scriptblox.com) scripts in a Roblox executor.

**Powered by [ScriptBlox.com](https://scriptblox.com)**

## Features

- Trending and latest scripts
- Search with filters, pagination and history
- Run, edit and copy scripts
- Favorites and run history
- JSON view with copy and download
- Resizable panel

## GetScript

Copy this line and run it in your executor:

```lua
loadstring(game:HttpGet("https://raw.githubusercontent.com/Edvxtrykkkkk/getscript-nocturn/refs/heads/main/Scriptblox.lua"))()
```

## Storage

```text
Chasse-Scriptblox/
├── Favorite/
│   ├── favorite1.json      # saved scripts (up to 2000 lines per file)
│   └── favorite2.json      # created when favorite1 is full
├── game_image/             # image cache, cleared on close
├── image/                  # image cache, cleared on close
├── history.json            # search history and executed scripts (max 20 each)
├── scriptblox_data1.json   # downloads (data1, data2, ...)
└── logo.png
```

## API

Base URL: `https://scriptblox.com` ([official docs](https://docs.scriptblox.com/docs/introduction))

| Endpoint | Used for |
| --- | --- |
| `GET /api/script/fetch?page=1&max=10` | Latest scripts |
| `GET /api/script/search?q=aimbot&page=1&max=10` | Search |
| `GET /api/script/trending` | Trending scripts and games (no parameters) |
| `GET /api/script/{slug}` | Script details |
| `GET /api/script/raw/{slug}` | Fallback when the details have no script source |

### Parameters

| Parameter | Values | Endpoint |
| --- | --- | --- |
| `q` | search keyword (required) | search |
| `page` | page number | fetch, search |
| `max` | 1–20 | fetch, search |
| `mode` | `free`, `paid` | fetch, search |
| `verified`, `key`, `universal`, `patched` | `1`, `0` | fetch, search |
| `strict` | `true`, `false` | search |
| `sortBy` | `updatedAt`, `createdAt`, `views`, `likeCount`, `dislikeCount` | fetch, search |
| `sortBy` | `accuracy` | search |
| `order` | `asc`, `desc` | fetch, search |

### Executor functions

| Function | Used for |
| --- | --- |
| `request` | API calls (required) |
| `loadstring` | Running scripts |
| `clip` | Copy buttons |
| `gethui`, `protect` | Hiding the GUI (optional) |
| `writefile`, `readfile`, `isfile` | Favorites, history, downloads |
| `isfolder`, `makefolder`, `listfiles` | Storage folders |
| `delfile`, `delfolder` | Removing cache and old files |
| `getcustomasset` | Images and logo |

## JSON Output

Shown in the **Output** tab. Values below are placeholders.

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
          "example"
        ],
        "key_link": null,
        "discord": null,
        "visibility": "public",
        "created_at": "2026-01-01T00:00:00.000Z",
        "updated_at": "2026-01-02T00:00:00.000Z",
        "last_bump": "",
        "matched": [],
        "owner": {
          "verified": false,
          "username": "example_user",
          "status": "",
          "profile_picture": "https://scriptblox.com/images/profile/example.png"
        }
      }
    ],
    "view": "search"
  }
}
```

`game_id`, `owner` and `key_link` come from the script details, so they are `null` until the details are loaded. `is_hub`, `discord` and `last_bump` are not listed in the official docs and keep their default values when the API does not send them.

### Home

`latest` and `trending` hold script objects like the one above. Script details are not fetched here, so `game_id`, `owner`, `key_link` and `discord` are `null`.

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
        "image": "https://scriptblox.com/images/script/example.png",
        "count": 3,
        "name": "Example Game"
      }
    ],
    "view": "games"
  }
}
```
