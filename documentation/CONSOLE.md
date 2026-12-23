# Console Documentation

### Introduction

This document describes all commands available in the `F8` in-game developer console and how to use them.

## `clear`
Clears the console command history.

## `quit`
Closes the game window and exits the client.

## `show_fps`
Enables the on-screen FPS counter overlay inside the console.

## `create_entity`
Spawns an entity of the given type at the specified coordinates.

| Command       | Entity Type | Position X | Position Y |
|---------------|-------------|------------|------------|
| create_entity | 1-4         | 0-1920     | 0-1080     |

## `delete_entity`
Deletes the entity matching the given ID.

| Command       | Entity ID  |
|---------------|------------|
| delete_entity | 0x00000001 |

## `create_wave`
Triggers the spawning of a new wave of enemies via the `RenderingEngine` / server.

## `god_mode`
Enables or disables invincibility mode for the player.

| Command  | Status           |
|----------|------------------|
| god_mode | enabled/disabled |

## `shoot_speed`
Adjusts the player's projectile firing speed.

| Command     | Speed |
|-------------|-------|
| shoot_speed | > 0.1 |

## `teleport`
Teleports the player to the specified coordinates.

| Command  | Position X | Position Y |
|----------|------------|------------|
| teleport | 0-1920     | 0-1080     |

## `set_lives`
Sets the player's remaining lives / health value.

| Command   | Lives |
|-----------|-------|
| set_lives | >10   |
