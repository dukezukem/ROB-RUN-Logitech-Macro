-- ROB RUN KL-545 Mk3 NoRecoil - Logitech G HUB Lua script
-- Gun: KL-545 (Assault rifle), Mk3, 600 rpm, 45 rounds per magazine.
-- Tuned for 800 DPI and 25 cm per 360 turn in ROB RUN.
-- Spray time: 4500 ms. Full pull: X=-7 Y=484 counts (Y down).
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
  {100, 0, 18},
  {200, -1, 17},
  {300, -1, 18},
  {400, -1, 16},
  {500, -2, 15},
  {600, 0, 16},
  {700, 0, 14},
  {800, 1, 13},
  {900, 1, 13},
  {1000, 2, 13},
  {1100, 2, 13},
  {1200, 2, 12},
  {1300, 1, 13},
  {1400, 1, 12},
  {1500, 0, 11},
  {1600, -1, 12},
  {1700, -2, 12},
  {1800, -2, 11},
  {1900, -3, 11},
  {2000, -2, 11},
  {2100, -1, 11},
  {2200, 0, 11},
  {2300, 0, 10},
  {2400, 2, 11},
  {2500, 2, 10},
  {2600, 1, 11},
  {2700, 0, 10},
  {2800, 0, 10},
  {2900, -1, 9},
  {3000, -1, 10},
  {3100, 0, 10},
  {3200, -1, 9},
  {3300, 0, 9},
  {3400, 0, 9},
  {3500, -1, 9},
  {3600, 0, 8},
  {3700, 0, 8},
  {3800, -1, 8},
  {3900, 0, 7},
  {4000, 0, 7},
  {4100, 0, 7},
  {4200, 0, 7},
  {4300, -1, 6},
  {4400, 0, 6},
  {4500, 0, 0},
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
