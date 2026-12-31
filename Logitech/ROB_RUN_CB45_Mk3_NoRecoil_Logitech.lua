-- ROB RUN CB45 Mk3 NoRecoil - Logitech G HUB Lua script
-- Gun: CB45 (Submachine gun), Mk3, 545 rpm, 40 rounds per magazine.
-- Tuned for 800 DPI and 25 cm per 360 turn in ROB RUN.
-- Spray time: 4404 ms. Full pull: X=0 Y=457 counts (Y down).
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

-- Steps: {time ms since trigger, mouse X counts, mouse Y counts (+ = down)}
local STEPS = {
  {0, 0, 0},
  {110, 0, 21},
  {220, 0, 16},
  {330, -1, 15},
  {440, -2, 15},
  {550, -2, 14},
  {661, -2, 15},
  {771, -1, 14},
  {881, -1, 14},
  {991, 0, 14},
  {1101, 1, 14},
  {1211, 0, 14},
  {1321, 2, 13},
  {1431, 0, 13},
  {1541, 1, 13},
  {1651, -1, 13},
  {1761, 0, 13},
  {1872, -2, 12},
  {1982, -1, 12},
  {2092, -2, 13},
  {2202, -2, 12},
  {2312, 0, 11},
  {2422, -1, 12},
  {2532, 1, 11},
  {2642, 0, 12},
  {2752, 1, 11},
  {2862, 1, 11},
  {2972, 1, 11},
  {3083, 2, 11},
  {3193, 1, 10},
  {3303, 2, 10},
  {3413, 2, 9},
  {3523, 1, 9},
  {3633, 1, 8},
  {3743, 0, 8},
  {3853, 1, 7},
  {3963, 0, 7},
  {4073, 0, 7},
  {4183, 0, 6},
  {4294, 0, 6},
  {4404, 0, 0},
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
