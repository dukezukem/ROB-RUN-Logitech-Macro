#!/usr/bin/env python3
"""Build Logitech G HUB Lua scripts that pull down the spray of ROB RUN guns.

The recoil patterns come from the ROB RUN game files (as shown on robrun.city).
Only full-auto guns are included. The script waits for a left mouse button press,
then moves the mouse down along the gun's recoil pattern for one full magazine.
It does not press the mouse button itself.

G HUB has no macro import file, so these are Lua scripts loaded in the ROB RUN
profile's scripting editor (Script -> Import).

Usage
-----
  python3 make_logitech.py --weapon mc-10 --mk 1
  python3 make_logitech.py --weapon kl-545 --mk 2 --dpi 1600 --cm360 20 --out my.lua
  python3 make_logitech.py --all --outdir ROB_RUN_Macros   # every gun and Mk
"""
import argparse
import os

from make_macro import WEAPONS, build_pattern

MAX_STEP = 127  # G HUB MoveMouseRelative allows -127..127 per call

HEADER = """\
-- ROB RUN {name} Mk{mk} NoRecoil - Logitech G HUB Lua script
-- Gun: {gun} ({kind}), Mk{mk}, {rpm} rpm, {shots} rounds per magazine.
-- Tuned for {dpi:g} DPI and {cm360:g} cm per 360 turn in ROB RUN.
-- Spray time: {total_ms} ms. Full pull: X={x} Y={y} counts (Y down).
--
-- How to use (Logitech G HUB):
--   1. Open G HUB and select the ROB RUN profile (or the Desktop profile).
--   2. Open the mouse, go to the scripting editor (the "< / >" icon).
--   3. Script menu -> Import -> pick this .lua file -> Save -> Run.
--   4. In game, hold the left mouse button to shoot. The script pulls the
--      mouse along the recoil pattern for one full magazine.
--      If you release the left button early, the pull stops too.
--
-- The script does not press the mouse button. It only moves the mouse.
-- The pull is per shot: the first shot lands on the crosshair, then the
-- script moves the mouse once before each following shot.

EnablePrimaryMouseButtonEvents(true)

-- Steps: {{time ms since trigger, mouse X counts, mouse Y counts (+ = down)}}
local STEPS = {{
"""

FOOTER = """\
}

local function move(dx, dy)
  while dx ~= 0 or dy ~= 0 do
    local sx = dx
    if sx > 127 then sx = 127 elseif sx < -127 then sx = -127 end
    local sy = dy
    if sy > 127 then sy = 127 elseif sy < -127 then sy = -127 end
    MoveMouseRelative(sx, sy)
    dx = dx - sx
    dy = dy - sy
  end
end

local function spray()
  local t0 = GetRunningTime()
  for i = 1, #STEPS do
    local s = STEPS[i]
    local wait = s[1] - (GetRunningTime() - t0)
    if wait > 0 then Sleep(wait) end
    if not IsMouseButtonPressed(1) then break end
    if s[2] ~= 0 or s[3] ~= 0 then move(s[2], s[3]) end
  end
end

function OnEvent(event, arg)
  if event == "MOUSE_BUTTON_PRESSED" and arg == 1 then
    spray()
  end
end
"""


def default_filename(slug, mk):
    return f"ROB_RUN_{WEAPONS[slug]['short']}_Mk{mk}_NoRecoil_Logitech.lua"


def build(slug, mk, dpi, cm360, strength):
    """Return (filename, lua_text, info_line) for one script."""
    w = WEAPONS[slug]
    if mk not in w["mks"]:
        raise SystemExit(f"{w['name']} has no Mk{mk}. Pick one of: "
                         + ", ".join("Mk%d" % k for k in w["mks"]))
    data = w["mks"][mk]
    shots = min(len(data["offsets"]), data["mag"])
    # counts per radian of aim = (dpi * cm360 / 2.54) counts per turn / (2*pi)
    k = dpi * cm360 / 2.54 / 6.283185307 * strength
    pts = build_pattern(data["offsets"], shots)
    interval = 60000.0 / w["rpm"]  # ms per shot

    # One move per shot: shot 1 lands at t=0, shot i+1 lands at t=i*interval.
    cum = [(round(-x * k), round(-y * k)) for x, y in pts]
    steps = [(0, 0, 0)]
    prev = (0, 0)
    for i in range(1, shots):
        t = int(round(i * interval))
        cx, cy = cum[i]
        steps.append((t, cx - prev[0], cy - prev[1]))
        prev = (cx, cy)
    total_ms = int(round(shots * interval))
    steps.append((total_ms, 0, 0))  # hold through the last shot

    rows = "".join(f"  {{{t}, {dx}, {dy}}},\n" for t, dx, dy in steps)
    text = HEADER.format(name=w["name"], gun=w["name"], kind=w["kind"], mk=mk,
                         rpm=w["rpm"], shots=shots, dpi=dpi, cm360=cm360,
                         total_ms=total_ms, x=prev[0], y=prev[1]) + rows + FOOTER
    info = (f"{w['name']} Mk{mk}: {shots} shots at {w['rpm']} rpm, {total_ms} ms, "
            f"{len(steps) - 1} moves, pull X={prev[0]} Y={prev[1]} counts (down)")
    return default_filename(slug, mk), text, info


def main():
    ap = argparse.ArgumentParser(
        description="Build ROB RUN recoil scripts for Logitech G HUB (Lua).")
    ap.add_argument("--weapon", choices=list(WEAPONS), default="kl-545",
                    help="Gun (default kl-545, the AK)")
    ap.add_argument("--mk", type=int, choices=[1, 2, 3], default=1, help="Mk level (default 1)")
    ap.add_argument("--dpi", type=float, default=800, help="Mouse DPI (default 800)")
    ap.add_argument("--cm360", type=float, default=25.0,
                    help="cm of mouse travel for a 360 turn in game (default 25)")
    ap.add_argument("--strength", type=float, default=1.0,
                    help="Pull strength multiplier (default 1.0; try 0.8-1.2)")
    ap.add_argument("--out", default=None,
                    help="Output file name (default ROB_RUN_<Gun>_Mk<N>_NoRecoil_Logitech.lua)")
    ap.add_argument("--all", action="store_true", help="Build every gun and Mk into --outdir")
    ap.add_argument("--outdir", default="ROB_RUN_Macros", help="Folder for --all (default ROB_RUN_Macros)")
    a = ap.parse_args()

    jobs = []
    if a.all:
        for slug, w in WEAPONS.items():
            for mk in w["mks"]:
                jobs.append((slug, mk, os.path.join(a.outdir, "Logitech", default_filename(slug, mk))))
    else:
        jobs.append((a.weapon, a.mk, a.out or default_filename(a.weapon, a.mk)))

    for slug, mk, out in jobs:
        fname, text, info = build(slug, mk, a.dpi, a.cm360, a.strength)
        folder = os.path.dirname(out)
        if folder:
            os.makedirs(folder, exist_ok=True)
        with open(out, "w", encoding="utf-8", newline="\n") as f:
            f.write(text)
        print(f"Wrote {out}: {info}; strength={a.strength}")
    if a.all:
        print(f"Done: {len(jobs)} files in {os.path.join(a.outdir, 'Logitech')}")


if __name__ == "__main__":
    main()
