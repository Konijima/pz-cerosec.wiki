# CeroSec

CeroSec is a Build 42 Project Zomboid mod. It puts a small 1993 Unix
computer behind the game's vanilla desktop computers: switch one on, sit
down, and a green terminal opens on a login prompt.
It is a real filesystem, real accounts and permissions, and a real shell with pipes, scripts and cron, all written in
plain Lua with no outside dependencies.
Some of those machines have modules screwed onto them that let commands reach out to the building's own doors, lights,
curtains, TV and generator through `/dev`, and further out over coax,
modem and radio, to other machines nearby.
It runs on the server, so what one player sees a machine doing is what every player sees it doing.
This wiki documents version 0.5.0. The mod is published on the Steam Workshop;
see [[Installing]].

<!-- src: 42/mod.info:4; 42/mod.info:5,8; 42/mod.info:5; 42/mod.info:8; workshop/workshop.txt:48,171 -->

## I want to...

| I want to... | Go to |
| --- | --- |
| Get the mod running at all | [[Installing]] |
| Sit down at a computer for the very first time | [[Your First Computer]] |
| Understand what happens between power-on and a login prompt | [[Your First Session]] |
| Try things without touching a save I care about | [[Sandbox Options]] |
| Look up a word I don't know (session, cwd, sudoer...) | [[Glossary]] |
| Find out what a specific command does | [[Command Index]] |
| Copy a working script instead of writing my own | [[Recipes Index]] |
| Wire a door, a light or another device to a computer | [[Controlling Devices]] |
| Get two machines talking to each other | [[Networking Overview]] |
| Fix a machine that won't boot, log in, or respond | [[Troubleshooting]] |
| Change or contribute to the mod itself | [[Architecture]] |

## See Also
- [[Your First Computer]]
- [[Command Index]]
- [[Troubleshooting]]
