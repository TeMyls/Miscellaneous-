import math

def angle_to(x1, y1, x2, y2):
    #in radians
    return math.atan2(y2 - y1, x2 - x1)

def distance_to(x1, y1, x2, y2):
    dx = x1 - x2
    dy = y1 - y2
    s = dx * dx + dy * dy
    return math.sqrt(s)

def in_bounds(x, y, w, h):
    return -1 < x < w and -1 < y < h


def clamp(value, lower, upper):
  return max(lower , min(value, upper))
  

def lerp(a, b, amount):
  return a + (b - a) * clamp(amount, 0, 1)

def create_1D_array(size, filler):
	return [filler] * size

def create_2D_array(rows, columns,filler):
	return [[filler]*columns for i in range(rows)]

def display_2D(array_2D):
    h=''
    for i in array_2D:
        for j in i:
                h = h + str(j) #+ " "
        h = h + '\n'
    print(h)

def distance_to_3D(x1, y1, z1, x2, y2, z2):
  return math.sqrt((x2 - x1) ^ 2 + (y2 - y1) ^ 2 + (z2 - z1) ^ 2)
  


def angle_to_3D(x1, y1, z1, x2, y2, z2):

    dx, dy, dz  = x2 - x1, y2 - y1, z2 - z1
    horizontal  = distance_to(x1, y1, x2, y2)
    length      = distance_to_3D(x1, y1, z1, x2, y2, z2)

    # azimuth, the same as the 2D angle
    angle_1 = angle_to(x1, y1, x2, y2)
    # elevation above the xy plane
    angle_2 = math.atan2(z2 - z1, horizontal)
    return angle_1, angle_2


def new_2D_point(x1, y1, angle, length):
    # angle is in radians
    # if this were moving it woulf be length or speed time dt/delta_time
    nx = x1 + math.cos(angle) * length
    ny = y1 + math.sin(angle) * length
    return nx, ny


def new_3D_point(x1, y1, z1, angle_1, angle_2, length):
    nx = x1 + math.cos(angle_2) * math.cos(angle_1) * length
    ny = y1 + math.cos(angle_2) * math.sin(angle_1) * length
    nz = z1 + math.sin(angle_2) * length
    return nx, ny, nz
