# Tiny Terrors Daycare

![Tiny Terrors Daycare promotional artwork](assets/tiny-terrors-daycare.png)

I wanted to make a Roblox game where you look after six little monsters, each with its own needs and personality. The daycare should feel a little chaotic. The controls should feel clear, even when you’re playing on a phone. I pulled out a few pieces of the project here, including a small example of how I approached game state.

## What I wanted the game to do

- A care loop that is understandable on a phone.
- Six creatures with distinct needs and personalities.
- Progress that can survive leaving and rejoining.
- Clear feedback when a player’s action changes the game state.
- Testing around persistence, UI behavior, pacing, and failure cases.

## What I worked on

- Defined the game concept, priorities, and player-facing experience.
- Guided AI-assisted development and iterative review.
- Evaluated mobile readability, onboarding, state flow, and save/rejoin risks.
- Turned findings into focused implementation and test work.
- Kept technical evidence separate from claims about player or release readiness.

## A closer look at game state

The standalone [`StatePatch.luau`](src/StatePatch.luau) sample demonstrates copy-on-write state updates: a patch changes only the required branches, keeps the caller’s previous snapshot untouched, and shares unaffected subtrees.

The accompanying [`StatePatch.spec.luau`](tests/StatePatch.spec.luau) contains 11 focused cases covering root and nested changes, missing paths, deletion, immutability, structural sharing, multiple operations, and payload isolation.

This sample was reconstructed for the portfolio and is not a copy of the private production game source. The 11 cases are included for inspection, but they are **not reported as executed here** because this public package intentionally omits the game’s Roblox test harness and no Luau runtime is bundled with the repository.

Read [the technical note](docs/TECHNICAL_SAMPLE.md) for the reasoning behind the sample.

## Where the game stands

The artwork and technical sample demonstrate the concept, design direction, and a narrow piece of engineering reasoning. They do not establish that the complete game is publicly released, commercially ready, or validated with unfamiliar players.

The original development repository remains private. This showcase excludes the private source tree, place files, credentials, service identifiers, monetization configuration, internal planning packets, and unreleased implementation details.

