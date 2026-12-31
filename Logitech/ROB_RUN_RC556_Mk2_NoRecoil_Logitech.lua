-- ROB RUN RC 5.56 Mk2 NoRecoil - Logitech G HUB Lua script
-- Gun: RC 5.56 (Assault rifle), Mk2, 667 rpm, 30 rounds per magazine.
-- Tuned for 800 DPI and 25 cm per 360 turn in ROB RUN.
-- Spray time: 2699 ms. Full pull: X=-22 Y=366 counts (Y down).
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
  {90, 1, 19},
  {180, 0, 15},
  {270, -2, 15},
  {360, -2, 15},
  {450, -3, 14},
  {540, -3, 14},
  {630, -2, 14},
  {720, -2, 13},
  {810, -1, 14},
  {900, 1, 13},
  {990, 1, 13},
  {1079, 2, 13},
  {1169, 1, 13},
  {1259, 0, 12},
  {1349, 0, 13},
  {1439, -2, 12},
  {1529, -3, 12},
  {1619, -2, 11},
  {1709, -3, 12},
  {1799, -2, 12},
  {1889, -1, 11},
  {1979, 0, 11},
  {2069, 1, 11},
  {2159, 1, 11},
  {2249, 1, 11},
  {2339, 0, 11},
  {2429, 0, 10},
  {2519, -1, 10},
  {2609, -2, 11},
  {2699, 0, 0},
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
