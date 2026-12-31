-- ROB RUN JP-7 Mk3 NoRecoil - Logitech G HUB Lua script
-- Gun: JP-7 (Submachine gun), Mk3, 750 rpm, 40 rounds per magazine.
-- Tuned for 800 DPI and 25 cm per 360 turn in ROB RUN.
-- Spray time: 3200 ms. Full pull: X=-41 Y=352 counts (Y down).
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
  {80, -1, 15},
  {160, -3, 11},
  {240, -4, 12},
  {320, -1, 11},
  {400, 0, 11},
  {480, 0, 11},
  {560, 2, 10},
  {640, -1, 11},
  {720, -2, 10},
  {800, -2, 11},
  {880, -3, 10},
  {960, -2, 10},
  {1040, 0, 9},
  {1120, 1, 10},
  {1200, 1, 9},
  {1280, -1, 10},
  {1360, -2, 9},
  {1440, -2, 9},
  {1520, -3, 9},
  {1600, -1, 9},
  {1680, -1, 8},
  {1760, 1, 9},
  {1840, 0, 8},
  {1920, 0, 9},
  {2000, -2, 8},
  {2080, -1, 8},
  {2160, -2, 8},
  {2240, -1, 8},
  {2320, -2, 8},
  {2400, -1, 8},
  {2480, -1, 7},
  {2560, -1, 8},
  {2640, -1, 7},
  {2720, -1, 7},
  {2800, -1, 7},
  {2880, -1, 7},
  {2960, -1, 7},
  {3040, 0, 6},
  {3120, -1, 7},
  {3200, 0, 0},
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
