# ROB RUN - Logitech recoil scripts (all full-auto guns)

This pack has a Logitech G HUB Lua script for every full-auto gun in ROB RUN. The script moves the mouse down along the gun's recoil pattern for one full magazine, so the shots stay on target. You hold the left mouse button yourself.

The patterns come from the ROB RUN game files (as shown on robrun.city). Each Mk has its own pattern and its own magazine size. The script moves the mouse once per shot for the length of one magazine.

## Guns in this pack

| Gun | Type | RPM | Shots Mk1 / Mk2 / Mk3 |
| --- | --- | --- | --- |
| KL-545 (the "AK") | Assault rifle | 600 | 30 / 30 / 45 |
| AP Scalar | Submachine gun | 1000 | 25 / 25 / 45 |
| CB45 | Submachine gun | 545 | 25 / 25 / 40 |
| JP-7 | Submachine gun | 750 | 25 / 25 / 40 |
| MC-10 | Submachine gun | 667 | 20 / 20 / 40 |
| RC 5.56 | Assault rifle | 667 | 30 / 30 / 50 |
| SR Reaper | Assault rifle | 750 | 20 / 20 / 40 |
| STAR-H (the "SCAR") | Assault rifle | 500 | 20 / 20 / 40 |
| TAG-12K | Shotgun (full auto) | 240 | 5 / 5 / 8 |

Semi-auto guns are not in this pack: DP-9, DRM-14, Harris 500, LBR-44, ORDR-12, Vulture 50. They fire one shot per click, so a "hold the button" spray script does not fit them.

## Files

| Path | Use |
| --- | --- |
| `Logitech/` | Logitech G HUB Lua scripts: `ROB_RUN_<Gun>_Mk<1-3>_NoRecoil_Logitech.lua` |
| `make_logitech.py` | Script that builds the Lua files for your own mouse and sensitivity |
| `ROB_RUN_Logitech_Macro_Pack.zip` | This pack as one zip file |

Each gun has one file for each Mk it has (Mk1, Mk2, Mk3; some guns have only Mk1-Mk2 or Mk1). Pick the file for the Mk of the gun in your loadout.

The prebuilt files are tuned for **800 DPI and 25 cm of mouse travel per 360 turn** in game. If your setup is different, make your own file (see Tune).

## Install (Logitech G HUB)

G HUB cannot import mouse-move macro files. These files are Lua scripts. They work on the G Pro X Superlight 2 and other Logitech G mice that G HUB supports.

1. Open Logitech G HUB. Pick the **ROB RUN** profile (or the **Desktop** profile and make it persistent).
2. Click the mouse, then open the scripting editor (the **< / >** icon on the profile bar).
3. Click **Create new Lua script**, give it a name.
4. Open **Script -> Import**, pick the file for your gun and Mk, for example `Logitech/ROB_RUN_MC10_Mk1_NoRecoil_Logitech.lua`.
5. Click **Save** and then **Run** (the script must show as running).
6. Turn off Onboard Memory mode for the mouse while you use the script.
7. In game, **hold the left mouse button** to shoot. The script pulls the mouse for one full magazine. If you let go of the left button early, the pull stops too.

The script does not press the mouse button. The gun fires from your own left click. One script runs at a time, so load the file for the gun you use, or use one script per game profile.

## Tune it for your mouse

Fire at a wall from about 10 m and look at the bullet line:

- The line still goes **up** -> the pull is too weak. Raise the pull.
- The line goes **down** -> the pull is too strong. Lower the pull.
- The line stays **level** -> good.

Rebuild the file with your numbers, import it again, and delete the old script:

```
python3 make_logitech.py --weapon mc-10 --mk 1 --dpi 800 --cm360 25 --strength 1.0 --out my_mc10.lua
```

- `--weapon`: gun key from the list: `kl-545`, `ap-scalar`, `cb45`, `jp-7`, `mc-10`, `rc-5-56`, `sr-reaper`, `star-h`, `tag-12k`.
- `--mk`: Mk level of the gun: 1, 2 or 3.
- `--dpi`: your mouse DPI.
- `--cm360`: the mouse distance in cm for a full 360 turn with your in-game General Sensitivity. Measure it once in game.
- `--strength`: fine tune. Start at 1.0; try 0.8 to 1.2.
- `--all --outdir ROB_RUN_Macros/Logitech` rebuilds every gun and Mk.

Aiming down sights (ADS) uses a different sensitivity, so it may need its own file with a different `--cm360`.

## Notes

- The script needs G HUB running and the correct profile active. G HUB sends the mouse moves itself, and game input settings can change the result.
- You must hold the left mouse button yourself. The script only moves the mouse.
- Scripts like this can break the game rules of ROB RUN. Use it at your own risk; your account can be banned.
- The files were checked for valid Lua syntax only. They were not tested in G HUB or in the game here.
