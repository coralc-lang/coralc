# Coral Mu library

The library follows the domain modules: `scene`, `physics`, `assets`,
`input`, `actions`, `cvars`, `render`, `events`, and `font`, alongside the
runtime modules `alloc`, `text`, `log`, and `cont`. Typed value layouts live
in `types.crl`.

Each module keeps `__mu_*` C declarations private and exposes public wrappers.
The complete surfaces are synchronized from Mu's `api/muengine_api.json` by
`tools/dump_language_api.py`; wrappers maintained by hand are preserved.

Typed pointer parameters use caller-owned pointers. Float values whose ABI
parameter ends in `Bits` are passed as the raw `f32` bit pattern in `usize`.
Regenerate after changing Mu's API with:

```sh
python3 tools/dump_api.py
python3 tools/dump_language_api.py
```
