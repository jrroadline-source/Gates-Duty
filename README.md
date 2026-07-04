# gates_scripts - Duty Management

Standalone duty management system for FiveM.

## Requirements
- [ox_lib](https://github.com/overextended/ox_lib)
- [Badger_Discord_API](https://github.com/BadgerAtkins/Badger_Discord_API) + Discord Ace Perms

## Installation
1. Move the `gates_scripts` folder into your resources directory.
2. Add `ensure gates_scripts` to your `server.cfg`.
3. Configure `config.lua` with your Discord Role IDs, + duty logging webhook.

## Usage
- Run the `/duty` command in-game to open the menu.
- Permissions are handled server-side via Discord roles.
- Status is reset automatically when a player disconnects.