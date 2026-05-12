class_name GridData
extends RefCounted

const GRID_SIZE: int = 8

var cells: Array = []


func _init() -> void:
	clear()


func clear() -> void:
	cells.clear()
	for y in GRID_SIZE:
		var row: Array = []
		row.resize(GRID_SIZE)
		row.fill(false)
		cells.append(row)


func is_occupied(x: int, y: int) -> bool:
	if x < 0 or x >= GRID_SIZE or y < 0 or y >= GRID_SIZE:
		return true
	return cells[y][x]


func can_place_piece(piece: PieceData, grid_x: int, grid_y: int) -> bool:
	for cell in piece.cells:
		if is_occupied(grid_x + cell.x, grid_y + cell.y):
			return false
	return true


func place_piece(piece: PieceData, grid_x: int, grid_y: int) -> void:
	for cell in piece.cells:
		cells[grid_y + cell.y][grid_x + cell.x] = true


func get_full_lines() -> Dictionary:
	var result: Dictionary = {"rows": [], "cols": []}
	for y in GRID_SIZE:
		var full: bool = true
		for x in GRID_SIZE:
			if not cells[y][x]:
				full = false
				break
		if full:
			result["rows"].append(y)
	for x in GRID_SIZE:
		var full: bool = true
		for y in GRID_SIZE:
			if not cells[y][x]:
				full = false
				break
		if full:
			result["cols"].append(x)
	return result


func clear_lines(lines: Dictionary) -> int:
	var cleared: int = 0
	for y in lines["rows"]:
		for x in GRID_SIZE:
			cells[y][x] = false
		cleared += 1
	for x in lines["cols"]:
		for y in GRID_SIZE:
			cells[y][x] = false
		cleared += 1
	return cleared


func can_place_any(pieces: Array[PieceData]) -> bool:
	for piece in pieces:
		for y in GRID_SIZE:
			for x in GRID_SIZE:
				if can_place_piece(piece, x, y):
					return true
	return false
