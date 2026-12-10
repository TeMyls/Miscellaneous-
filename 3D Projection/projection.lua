local function world_to_screen(wx, wy, wz, is_orthographic, vx, vy, vw, vh)
  
  vx, vy = vx or 0, vy or 0
  vw, vh = vw or SCREEN_WIDTH, vh or SCREEN_HEIGHT

  local nx, ny = wx, wy
  if not is_orthographic then
    nx, ny = wx / wz, wy / wz
  end

  return {
    x = vx + ((nx + 1) / 2) * vw,
    y = vy + ((-ny + 1) / 2) * vh,
  }
end

local function screen_to_world(sx, sy, vx, vy, vw, vh)
  vx, vy = vx or 0, vy or 0
  vw, vh = vw or SCREEN_WIDTH, vh or SCREEN_HEIGHT

  return {
    x = (sx - vx) / vw * 2 - 1,
    y = (sy - vy) / vh * -2 + 1,
    z = 1,
  }
end