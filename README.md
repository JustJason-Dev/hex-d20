# Hex Dice Roll

A lightweight, standalone FiveM resource that lets a player roll a 20-sided die with `/roll`. The server generates the result and displays a compact tie-dye-styled notification for the roller and players within 20 metres.

## Installation

1. Extract `Hex-Dice-Roll` into your server's `resources` folder.
2. Add this line to `server.cfg`:

   ```cfg
   ensure Hex-Dice-Roll
   ```

3. Restart the server or start the resource.
4. In-game, use `/roll`.

## Settings

Open `server.lua` to adjust:

- `ROLL_COOLDOWN`: minimum seconds between rolls per player (default: 2).
- `BROADCAST_RADIUS`: nearby-player radius in metres (default: 20.0).
- `DISPLAY_DURATION`: notification duration in milliseconds (default: 5000).

## Notes

- No framework, database, inventory, or external dependency is required.
- The server creates the random result; clients cannot choose or alter the number.
- The notification is intentionally small and appears near the bottom centre of the screen.
