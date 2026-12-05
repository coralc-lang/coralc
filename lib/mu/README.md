# Coral Mu library

`engine_api.crl` is the complete typed declaration surface for Mu engine
`__mu_*` C symbols. It is generated from Mu's `api/muengine_api.json` with
`tools/dump_language_api.py`. The `engine_api` module is exported from
`lib.crl`; `types.crl` contains the shared binary layouts.

Use the existing `scene`, `text`, `alloc`, `cont`, and `log` modules for their
convenience wrappers. Import `engine_api` for all remaining host exports,
including body controls, characters, joints, vehicles, physics queries,
assets, input, actions, cvars, debug rendering, events, and font queries.

Typed pointer parameters use caller-owned pointers. Float values whose ABI
parameter ends in `Bits` are passed as the raw `f32` bit pattern in `usize`.
Regenerate after changing Mu's API with:

```sh
python3 tools/dump_api.py
python3 tools/dump_language_api.py
```
