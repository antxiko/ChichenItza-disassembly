# Chichén Itzá - commented disassembly

*(También [en español](README.es.md).)*

The commented disassembly of **Chichén Itzá** (Aventuras AD, 1992) for the MSX, a two-sided tape.

- **100 %** of the binary explained: 8,267 bytes of code and 83,452 of named data; not one byte unassigned.
- **41.1 %** of the instructions commented, 654 routines and labels.
- The listing reassembles into the dump **byte for byte** (`make verify`).
- **A map of each part to move around**, with every screen: [PART ONE](https://antxiko.github.io/ChichenItza-disassembly/PART-ONE.html) and [PART TWO](https://antxiko.github.io/ChichenItza-disassembly/PART-TWO.html).
- **A signature hidden in the loading screen** and two messages in English behind a single word: [SECRETS AND BUGS](docs/SECRETS-AND-BUGS.md).
- The whole solution, played order by order by the tests: [THE SOLUTION](docs/THE-SOLUTION.md), and what each god wants: [THE APPARITIONS](docs/THE-APPARITIONS.md).
- Every picture comes from running the tape on our own emulator.

The site: <https://antxiko.github.io/ChichenItza-disassembly/>
(in Spanish: <https://antxiko.github.io/ChichenItza-disassembly/es/>).

## Rebuilding it

The image of the original is not distributed. Put yours in the root as `chichen_a.tsx` (sha1 `78c25d63...`) and run `make`. The details are in [UNDER THE HOOD](docs/UNDER-THE-HOOD.md).

## Legal

The game belongs to its rights holders. The licence in `LICENSE` covers only the tools, comments, analysis and documentation here. See [LEGAL-NOTICE.md](LEGAL-NOTICE.md).
