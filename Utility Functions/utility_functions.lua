local function clamp(value, lower, upper)
  return math.max(lower , math.min(value, upper))
end

local function distance_to(x1, y1, x2, y2)
  return math.sqrt((x2 - x1) ^ 2 + (y2 - y1) ^ 2)
end

local function lerp(a, b, pct)
  return a + (b - a) * pct
end

local function angle_to(x1, y1, x2, y2)
  return math.atan( y2 - y1, x2 - x1)
end

local function distance_to_3D(x1, y1, z1, x2, y2, z2)
  return math.sqrt((x2 - x1) ^ 2 + (y2 - y1) ^ 2 + (z2 - z1) ^ 2)
  
end

local function angle_to_3D(x1, y1, z1, x2, y2, z2)

  local dx, dy, dz = x2 - x1, y2 - y1, z2 - z1
  local horizontal = distance_to(x1, y1, x2, y2)
  local length      = distance_to_3D(x1, y1, z1, x2, y2, z2)

  -- azimuth, the same as the 2D angle
  local angle_1 = angle_to(x1, y1, x2, y2)
  -- elevation above the xy plane
  local angle_2 = math.atan(z2 - z1, horizontal)
end

local function new_2D_point(x1, y1, angle, length)
  -- angle is in radians
  -- if this were moving it woulf be length or speed time dt/delta_time
  local nx = x1 + math.cos(angle) * length
  local ny = y1 + math.sin(angle) * length
  return nx, ny
end

local function new_3D_point(x1, y1, z1, angle_1, angle_2, length)
  local nx = x1 + math.cos(angle_2) * math.cos(angle_1) * length
  local ny = y1 + math.cos(angle_2) * math.sin(angle_1) * length
  local nz = z1 + math.sin(angle_2) * length
  return nx, ny, nz
end

local function create_2D_array(width, height, filler)
  local array_2d = {}

  for y = 1, height do
    table.insert( array_2d, {})
    for x = 1, width do
      -- in the case the array is an array
      table.insert( array_2d[y], filler )
    end
  end

  return array_2d
end

local function create_1D_array(length, filler)
  local array_1d = {}

  
  for x = 1, length do
    -- in the case the array is an array
    table.insert( array_1d, filler )
  end


  return array_1d
end

local function display2d(array2d)
  local s = ""
  for y = 1, #array2d do
      s = s.."["
      for x = 1, #array2d[y] do
        s = s.." "..tostring(array2d[y][x])..", "
        --s = s.." "..colors[array2d[y][x]]..", "
      end
      s = s.."]".."\n"
  end
  print(s)
end

local function display1d(array1d)
  local s = "["
  for i= 1, #array1d do
    s = s.." "..tostring(array1d[i])..", "
    --s = s.." "..colors[array2d[y][x]]..", "
  end
  s = s.."]".."\n"

  print(s)
end

local function remove_choice(tbl, value)
    for i = #tbl, 1, -1 do
        if tbl[i] == value then
            table.remove(tbl, i)
            return
        end
    end
end

local function in_bounds(x, y, grid_w, grid_h)
  return 0 < x and x < grid_w  and  0 < y and x < grid_h 
end

local function array2d_to_world(x, y, tilesize)
  local _x = (x - 1) * tilesize
  local _y = (y - 1) * tilesize
  return _x , _y
end

local function world_to_array2d(x, y, world_level_width, level_width, world_level_height, level_height)
  local _x = math.floor(((x/world_level_width) * level_width)) + 1
  local _y = math.floor(((y/world_level_height) * level_height)) + 1
  return _x , _y
end