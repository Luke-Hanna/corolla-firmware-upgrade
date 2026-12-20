# Notes for automated agents

- Never flash an image to a device unless the user explicitly asks and has
  confirmed the installed head unit model.
- Never write an SD card or USB device unless the user says it is inserted and
  asks for it. Back the card up first and verify the backup byte for byte.
- Never commit Toyota firmware (`*.DAT`), card images, third-party binaries
  (JPEXS), or secrets. Car and phone Bluetooth addresses live in the boards'
  NVS, not in code.
- Verify offline first (`make test`, the simulator, `gavn verify`) before
  asking for an in-car test, and say exactly what the car test should show.
- Music must keep playing through everything: never add a step that stops or
  re-routes audio without the user asking.
- Read `docs/lessons.md` before changing the UI: AVM1 and the JPEXS compiler
  have traps that pass every desktop check and fail in the car.
