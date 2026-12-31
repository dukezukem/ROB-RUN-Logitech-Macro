-- ROB RUN KL-545 Mk1 NoRecoil - Logitech G HUB Lua script
-- Gun: KL-545 (Assault rifle), Mk1, 600 rpm, 30 rounds per magazine.
-- Tuned for 800 DPI and 25 cm per 360 turn in ROB RUN.
-- Spray time: 3000 ms. Full pull: X=-3 Y=428 counts (Y down).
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
  {100, 0, 21},
  {200, -1, 20},
  {300, -1, 21},
  {400, -2, 19},
  {500, -1, 18},
  {600, -1, 18},
  {700, 0, 16},
  {800, 1, 17},
  {900, 2, 15},
  {1000, 2, 15},
  {1100, 2, 15},
  {1200, 2, 15},
  {1300, 2, 14},
  {1400, 1, 14},
  {1500, 0, 14},
  {1600, -1, 14},
  {1700, -2, 14},
  {1800, -3, 13},
  {1900, -3, 13},
  {2000, -3, 13},
  {2100, -1, 13},
  {2200, 0, 12},
  {2300, 1, 13},
  {2400, 1, 12},
  {2500, 2, 12},
  {2600, 2, 12},
  {2700, 0, 12},
  {2800, -1, 12},
  {2900, -1, 11},
  {3000, 0, 0},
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
