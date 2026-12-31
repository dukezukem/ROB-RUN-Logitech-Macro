-- ROB RUN STAR-H Mk3 NoRecoil - Logitech G HUB Lua script
-- Gun: STAR-H (Assault rifle), Mk3, 500 rpm, 40 rounds per magazine.
-- Tuned for 800 DPI and 25 cm per 360 turn in ROB RUN.
-- Spray time: 4800 ms. Full pull: X=-45 Y=581 counts (Y down).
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
  {120, -1, 28},
  {240, -2, 20},
  {360, -3, 21},
  {480, -4, 20},
  {600, -4, 19},
  {720, -3, 19},
  {840, -2, 19},
  {960, -1, 19},
  {1080, 0, 18},
  {1200, 0, 18},
  {1320, 1, 18},
  {1440, 0, 17},
  {1560, -1, 17},
  {1680, -2, 16},
  {1800, -3, 17},
  {1920, -3, 16},
  {2040, -4, 16},
  {2160, -3, 15},
  {2280, -2, 15},
  {2400, -1, 15},
  {2520, -1, 15},
  {2640, 0, 15},
  {2760, -1, 14},
  {2880, -2, 14},
  {3000, -1, 14},
  {3120, -1, 13},
  {3240, -2, 13},
  {3360, -1, 12},
  {3480, -1, 12},
  {3600, 0, 11},
  {3720, -1, 11},
  {3840, 0, 11},
  {3960, 1, 10},
  {4080, 0, 9},
  {4200, 1, 10},
  {4320, 1, 8},
  {4440, 0, 9},
  {4560, 1, 9},
  {4680, 0, 8},
  {4800, 0, 0},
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
