# SX Coordinates Script

A simple FiveM script that displays player coordinates in-game with a toggle command.

## Features

- Toggle coordinate display with `/coordinates` command
- Shows X, Y, Z coordinates and heading
- Real-time coordinate updates
- Clean on-screen display

## Installation

1. Download or clone this script to your FiveM server's `resources` folder
2. Add `ensure sx_coordinates` to your `server.cfg`
3. Restart your server or use `refresh` and `start sx_coordinates` commands

## Usage

- Type `/coordinates` in chat to toggle the coordinate display on/off
- When enabled, coordinates will appear on the left side of your screen
- Coordinates update in real-time as you move

## Commands

- `/coordinates` - Toggle coordinate display on/off

## Files

- `fxmanifest.lua` - Resource manifest file
- `client.lua` - Main client-side script
- `README.md` - This documentation file
