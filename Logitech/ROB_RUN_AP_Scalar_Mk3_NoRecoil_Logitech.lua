-- ROB RUN AP Scalar Mk3 NoRecoil - Logitech G HUB Lua script
-- Gun: AP Scalar (Submachine gun), Mk3, 1000 rpm, 45 rounds per magazine.
-- Tuned for 800 DPI and 25 cm per 360 turn in ROB RUN.
-- Spray time: 2700 ms. Full pull: X=-5 Y=456 counts (Y down).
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
  {60, 0, 19},
  {120, -1, 14},
  {180, -2, 13},
  {240, -1, 14},
  {300, -1, 13},
  {360, 0, 13},
  {420, 1, 13},
  {480, 1, 13},
  {540, 0, 13},
  {600, -1, 12},
  {660, -1, 13},
  {720, -1, 12},
  {780, -1, 12},
  {840, -1, 12},
  {900, 1, 12},
  {960, 1, 11},
  {1020, 0, 12},
  {1080, 0, 11},
  {1140, -1, 12},
  {1200, -2, 11},
  {1260, -1, 11},
  {1320, 0, 10},
  {1380, 0, 11},
  {1440, 1, 11},
  {1500, 0, 10},
  {1560, 0, 11},
  {1620, 1, 10},
  {1680, 0, 10},
  {1740, 0, 9},
  {1800, 1, 10},
  {1860, 0, 9},
  {1920, 0, 9},
  {1980, 0, 8},
  {2040, 0, 8},
  {2100, 1, 8},
  {2160, 0, 7},
  {2220, 0, 7},
  {2280, 0, 7},
  {2340, 0, 7},
  {2400, 0, 6},
  {2460, 1, 6},
  {2520, 0, 5},
  {2580, 0, 6},
  {2640, 0, 5},
  {2700, 0, 0},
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
