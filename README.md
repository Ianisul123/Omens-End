# Omen's End

![Godot](https://img.shields.io/badge/Godot-4.x-478CBF?logo=godotengine&logoColor=white)
![GDScript](https://img.shields.io/badge/Language-GDScript-blue)
![Genre](https://img.shields.io/badge/Genre-Survival%20Horror-darkred)
![Status](https://img.shields.io/badge/Status-Prototype-orange)

## Overview

Omen's End is a first-person survival horror game
developed as a team project during Semester 4 at
Fontys University of Applied Sciences.

The game takes place in a dark forest where the player
must collect resources, build traps and survive a
dangerous creature.

The project focuses on tension, isolation, resource
management and time pressure, combined with a
retro PSX-inspired visual style.

## Gameplay Loop

1. Explore the forest.
2. Collect wood.
3. Build traps using collected resources.
4. Prepare before the survival phase begins.
5. Avoid the creature and survive the night.

The current prototype implements one playable night.
The original game concept aims for seven nights
with increasing difficulty.

## Core Features

- First-person movement and camera controls
- Sprinting and flashlight mechanics
- Wood collection and resource management
- Raycast-based trap placement
- Resource-based crafting
- Preparation and survival phases
- Creature chase integration
- Interactive HUD and gameplay messages
- Victory and game-over screens

## Gameplay Screenshots

### Forest Environment

![Forest](docs/screenshots/forest.png)


### Resource Collection

![Resource Collection](docs/screenshots/resource-collection.png)

### Trap Placement

![Trap Placement](docs/screenshots/trap-placement.png)

### Survival Phase

![Survival](docs/screenshots/survival.png)

### Night Survived / Finished

![Night Survived](docs/screenshots/night-survived.png)

## Technologies

| Technology | Purpose |
|---|---|
| Godot Engine 4 | Game engine |
| GDScript | Gameplay programming |
| CharacterBody3D | Player movement and physics |
| Area3D | Collision-based interactions |
| RayCast3D | Trap placement |
| Timer | Gameplay phases and UI messages |
| Git / GitLab | Version control and collaboration |

## Gameplay Architecture

The gameplay is organized into scripts responsible
for different gameplay systems.

| Script | Responsibility |
|---|---|
| `player.gd` | Movement, sprinting, camera and flashlight |
| `world.gd` | Gameplay phases, timer, resources and HUD |
| `wood_resource.gd` | Wood collection and interactions |
| `trap_spot.gd` | Fixed trap interactions |
| `placeable_trap.gd` | Placeable trap interactions |
| `monster.gd` | Creature behaviour |
| `creature_sighting.gd` | Creature-related gameplay |

## My Contributions

As a gameplay developer, my main contributions included:

- Setting up the initial Godot project.
- Developing first-person player movement and controls.
- Implementing sprinting and flashlight functionality.
- Developing the resource collection system.
- Implementing trap building and raycast-based placement.
- Developing preparation and survival gameplay phases.
- Implementing timers, HUD updates and interaction messages.
- Integrating the creature into the core gameplay loop.
- Building the forest environment and campsite.
- Debugging gameplay and resolving Git merge issues.

## Technical Implementation

### Player Controller

The player controller uses CharacterBody3D for movement,
gravity and collision handling.

Mouse input controls camera rotation, while sprinting
changes the player's movement speed.

### Resource Management

Wood is collected through proximity-based interactions.
Building a trap requires two units of wood.

### Trap Placement

The trap placement system uses raycasting to determine
the placement position and checks available resources
before creating a trap.

### Gameplay Phases

The gameplay loop consists of two phases:

- Preparation: exploration, resource collection and traps.
- Survival: the creature becomes active and the player
  must survive for 60 seconds.

### User Interface

The HUD displays remaining time, collected wood,
placed traps, interaction prompts and gameplay results.

## Development Team

- Ianis Marian Buturca - Gameplay development
- Kyra van Tongeren - Creature development and collaboration

Developed as part of Semester 4 Game Design at
Fontys University of Applied Sciences.

## Repository Scope

This repository is a source code portfolio showcasing
gameplay programming and technical contributions.

Third-party assets, imported models, textures, audio,
and game scenes are excluded from this repository.

The repository is not a standalone playable Godot
project. The complete prototype is maintained separately.

## Asset Credits

The original prototype uses third-party assets.
These assets are not redistributed in this repository.

Vehicle SFX Free by heyheythere:
https://heyheythere.itch.io/vehicle-sfx-free

Licensed under CC BY 4.0:
https://creativecommons.org/licenses/by/4.0/

## Project Status

Academic gameplay prototype and technical portfolio.

## Author

Ianis Marian Buturca

GitHub: https://github.com/Ianisul123