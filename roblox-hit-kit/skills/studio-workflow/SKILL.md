---
name: studio-workflow
description: Use Roblox Studio MCP safely and productively from Claude. Use when connecting to Studio, inspecting a Roblox place, editing scripts or instances, inserting assets, generating models/materials/animations, or playtesting through MCP tools.
---

# Roblox Studio workflow

## Purpose

Use this skill when work needs Roblox Studio's built-in MCP server. Keep the loop grounded in the live Studio session: connect, inspect, read, edit, playtest, check output.

The official tool list and setup path are in the playbook, ch. 08 (`../../playbook/08-engineering.md` from this folder).

## Start every Studio session

1. Run `list_roblox_studios` first. If more than one Studio window is open, confirm with the user which place you're working on before changing anything (there is no "set active Studio" tool; follow what `list_roblox_studios` returns).
2. Run `get_studio_state` to confirm the play state and which DataModel (Edit, Server, Client) you're in.
3. Read the project's `CLAUDE.md`, and `studio/ledger.md` or a roadmap file if there is one, before deciding what to build next.
4. **Find out where the code lives.** If the project uses Rojo (a `default.project.json` in the repo), the files in `src/` are the source of truth: edit them on disk, let Rojo sync, and never `multi_edit` a synced script in Studio (the next sync overwrites it). Use Studio edits only for things Rojo doesn't manage (geometry, lighting, instances outside the synced folders).

## Tool loading

If the Studio MCP tools are deferred in the current session, load the exact tools you need with tool search before calling them.

## Code change rule

For scripts:

1. Locate with `script_search` or `script_grep` (or search `src/` on disk in a Rojo project).
2. Read the target with `script_read` (or read the file).
3. Edit with `multi_edit` (or edit the file and let Rojo sync).
4. Playtest with `start_stop_play`.
5. Check `get_console_output`.

Never edit a script you have not read in the current task.

## Instance and world changes

- `search_game_tree` to find objects; `inspect_instance` before changing a specific object or hierarchy.
- `execute_luau` for small targeted queries, scene setup, or one-off validation. Mind the DataModel: Edit for building, Server/Client during play.
- Server-authoritative logic for currency, inventory, purchases, item grants and progression (`security-economy`).

## Assets

- Search first with `search_asset`.
- Insert third-party Creator Store or inventory assets with `insert_asset` into a quarantine folder first, then run `creator-store-security-audit` before trusting them or leaving their scripts enabled.
- Generate only when nothing existing fits: `generate_mesh` (one custom mesh), `generate_material` (a surface look), `generate_procedural_model` (configurable primitive-built models), `generate_animation`, `generate_avatar`. Long jobs: `wait_job_finished`.
- `store_image` / `upload_image` turn local or web images into Roblox assets.

## Playtesting

- `start_stop_play` for live verification.
- `character_navigation`, `user_keyboard_input` and `user_mouse_input` to exercise gameplay and UI.
- `screen_capture` to verify visual state.
- Always check `get_console_output` after a playtest.
- `save_place` after the owner approves a change (the place must have been saved by hand once).

## Roadmap discipline

Only mark roadmap items complete after implementation, testing, and explicit human approval. Use an "awaiting approval" marker when a feature is built and tested but not yet approved.

## Next

With Studio connected, move to the task: `luau-architecture` for code, `ui-implementation` for UI, `debugging-bugfix` for a bug. If you're unsure what to work on, `brick-by-brick` decides the next brick.
