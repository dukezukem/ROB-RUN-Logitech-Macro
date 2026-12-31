-- ROB RUN CB45 Mk1 NoRecoil - Logitech G HUB Lua script
-- Gun: CB45 (Submachine gun), Mk1, 545 rpm, 25 rounds per magazine.
-- Tuned for 800 DPI and 25 cm per 360 turn in ROB RUN.
-- Spray time: 2752 ms. Full pull: X=-15 Y=383 counts (Y down).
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
  {110, 0, 25},
  {220, 0, 18},
  {330, -2, 18},
  {440, -1, 18},
  {550, -3, 17},
  {661, -2, 17},
  {771, -1, 17},
  {881, -1, 16},
  {991, -1, 17},
  {1101, 1, 16},
  {1211, 1, 16},
  {1321, 2, 16},
  {1431, 0, 15},
  {1541, 1, 15},
  {1651, 0, 15},
  {1761, -1, 15},
  {1872, -2, 15},
  {1982, -2, 14},
  {2092, -2, 15},
  {2202, -2, 14},
  {2312, -1, 14},
  {2422, 0, 14},
  {2532, 0, 13},
  {2642, 1, 13},
  {2752, 0, 0},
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
