-- ROB RUN SR Reaper Mk2 NoRecoil - Logitech G HUB Lua script
-- Gun: SR Reaper (Assault rifle), Mk2, 750 rpm, 20 rounds per magazine.
-- Tuned for 800 DPI and 25 cm per 360 turn in ROB RUN.
-- Spray time: 1600 ms. Full pull: X=13 Y=249 counts (Y down).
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
  {80, 0, 20},
  {160, -1, 15},
  {240, -1, 14},
  {320, 0, 14},
  {400, 1, 14},
  {480, 2, 14},
  {560, 2, 14},
  {640, 2, 13},
  {720, 1, 13},
  {800, 0, 13},
  {880, 0, 12},
  {960, -1, 12},
  {1040, 0, 13},
  {1120, 1, 11},
  {1200, 2, 12},
  {1280, 1, 12},
  {1360, 2, 11},
  {1440, 2, 11},
  {1520, 0, 11},
  {1600, 0, 0},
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
