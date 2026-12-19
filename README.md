# Slow and Steady

A patience puzzle game about a slow tortoise. Each tap sends a tortoise one slow stride toward your finger through an open garden, and you plan the cheapest way to get everyone fed.

The levels follow the maths of optimal transport, one chapter per idea:

| Levels | Chapter | Rule |
|---|---|---|
| 1–5 | Linear | One tortoise; every stride costs one tap |
| 6–10 | Kantorovich | Nests of babies go to snack patches; families may split |
| 11–15 | Monge | Families must eat together at one patch |
| 16–20 | Wasserstein | Strides get tiring: a k-stride trip costs k² |
| 21–25 | Sinkhorn | Bigger colonies; a free, blurry Sinkhorn hint |
| 26+ | Regularization | Score = taps − ε × entropy of your plan |

Every level's par is computed by the game and checked to be achievable.

## Files

- `index.html`: the whole game in one file. Open it in a browser to play.
- `android/`: Android app that wraps the game for Google Play. See [android/README.md](android/README.md) for building and publishing.
