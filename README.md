# Tiny Terrors Daycare

![Tiny Terrors Daycare promotional artwork](assets/tiny-terrors-daycare.png)

Tiny Terrors Daycare is a Roblox development project about caring for six little monsters, learning their personalities, and managing a playful daycare. This public repository is a deliberately small portfolio showcase—not the full game repository.

## What the project explores

- A care loop that is understandable on a phone.
- Six creatures with distinct needs and personalities.
- Progress that can survive leaving and rejoining.
- Clear feedback when a player’s action changes the game state.
- Testing around persistence, UI behavior, pacing, and failure cases.

## My contribution

- Defined the game concept, priorities, and player-facing experience.
- Guided AI-assisted development and iterative review.
- Evaluated mobile readability, onboarding, state flow, and save/rejoin risks.
- Turned findings into focused implementation and test work.
- Kept technical evidence separate from claims about player or release readiness.

## Selected technical sample

The standalone [`StatePatch.luau`](src/StatePatch.luau) sample demonstrates copy-on-write state updates: a patch changes only the required branches, keeps the caller’s previous snapshot untouched, and shares unaffected subtrees.

The accompanying [`StatePatch.spec.luau`](tests/StatePatch.spec.luau) contains 11 focused cases covering root and nested changes, missing paths, deletion, immutability, structural sharing, multiple operations, and payload isolation.

This sample was reconstructed for the portfolio and is not a copy of the private production game source. The 11 cases are included for inspection, but they are **not reported as executed here** because this public package intentionally omits the game’s Roblox test harness and no Luau runtime is bundled with the repository.

Read [the technical note](docs/TECHNICAL_SAMPLE.md) for the reasoning behind the sample.

## Current status and boundaries

The artwork and technical sample demonstrate the concept, design direction, and a narrow piece of engineering reasoning. They do not establish that the complete game is publicly released, commercially ready, or validated with unfamiliar players.

The original development repository remains private. This showcase excludes the private source tree, place files, credentials, service identifiers, monetization configuration, internal planning packets, and unreleased implementation details.

