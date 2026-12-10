SCREEN_WIDTH = 500
SCREEN_HEIGHT = 500

def screen_to_world(sx, sy, vx = 0, vy = 0, vw= SCREEN_WIDTH, vh = SCREEN_HEIGHT):
	return [
		# x, y, z
		(sx - vx) / vw * 2 - 1,
		(sy - vy) / vh * -2 + 1,
		1
		
	]
	
def world_to_screen(wx, wy, wz, is_orthographic = True, vx = 0, vy = 0, vw = SCREEN_WIDTH, vh = SCREEN_HEIGHT):
	nx, ny = wx, wy
	if not is_orthographic:
		nx, ny = wx / wz, wy / wz
		
	return [
		# x, y
		vx + ((nx + 1) / 2) * vw,
		vy + ((-ny + 1) / 2) * vh
		
	]


print("World Coords", 
screen_to_world(50, 50))
print("Screen Coords", world_to_screen(0.3, 0.3, 0.4))