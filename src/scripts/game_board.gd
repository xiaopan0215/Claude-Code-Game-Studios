class_name GameBoard
extends Node2D

const CELL_SIZE: int = 56
const GRID_SIZE: int = 8
const BOARD_SIZE: int = CELL_SIZE * GRID_SIZE

var highlight_cells: Array[Vector2i] = []
var highlight_valid: bool = false
var cell_colors: Array = []  # Array of Array of Color


func _ready() -> void:
	reset_colors()


func reset_colors() -> void:
	cell_colors.clear()
	for y in GRID_SIZE:
		var row: Array = []
		row.resize(GRID_SIZE)
		row.fill(Color.TRANSPARENT)
		cell_colors.append(row)
	queue_redraw()


func place_piece_visual(piece: PieceData, grid_x: int, grid_y: int) -> void:
	for cell in piece.cells:
		var cx: int = grid_x + cell.x
		var cy: int = grid_y + cell.y
		if cx >= 0 and cx < GRID_SIZE and cy >= 0 and cy < GRID_SIZE:
			cell_colors[cy][cx] = piece.color
	queue_redraw()


func clear_lines_visual(lines: Dictionary) -> void:
	for y in lines["rows"]:
		for x in GRID_SIZE:
			cell_colors[y][x] = Color.TRANSPARENT
	for x in lines["cols"]:
		for y in GRID_SIZE:
			cell_colors[y][x] = Color.TRANSPARENT
	queue_redraw()


func set_highlight(cells: Array[Vector2i], valid: bool) -> void:
	highlight_cells = cells
	highlight_valid = valid
	queue_redraw()


func clear_highlight() -> void:
	highlight_cells.clear()
	queue_redraw()


func screen_to_grid(screen_pos: Vector2) -> Vector2i:
	var local_pos: Vector2 = screen_pos - global_position
	var gx: int = floori(local_pos.x / CELL_SIZE)
	var gy: int = floori(local_pos.y / CELL_SIZE)
	return Vector2i(gx, gy)


func is_pos_on_board(screen_pos: Vector2) -> bool:
	var local_pos: Vector2 = screen_pos - global_position
	return local_pos.x >= 0 and local_pos.x < BOARD_SIZE and local_pos.y >= 0 and local_pos.y < BOARD_SIZE


func _draw() -> void:
	draw_rect(Rect2(0, 0, BOARD_SIZE, BOARD_SIZE), Color("1a1a2e"))

	for y in GRID_SIZE:
		for x in GRID_SIZE:
			if cell_colors[y][x] != Color.TRANSPARENT:
				var rect := Rect2(x * CELL_SIZE + 1, y * CELL_SIZE + 1, CELL_SIZE - 2, CELL_SIZE - 2)
				draw_rect(rect, cell_colors[y][x])

	var h_color: Color = Color(0.2, 1.0, 0.2, 0.3) if highlight_valid else Color(1.0, 0.2, 0.2, 0.3)
	for cell in highlight_cells:
		if cell.x >= 0 and cell.x < GRID_SIZE and cell.y >= 0 and cell.y < GRID_SIZE:
			var rect := Rect2(cell.x * CELL_SIZE + 1, cell.y * CELL_SIZE + 1, CELL_SIZE - 2, CELL_SIZE - 2)
			draw_rect(rect, h_color)

	for i in GRID_SIZE + 1:
		draw_line(Vector2(i * CELL_SIZE, 0), Vector2(i * CELL_SIZE, BOARD_SIZE), Color("2a2a4e"))
		draw_line(Vector2(0, i * CELL_SIZE), Vector2(BOARD_SIZE, i * CELL_SIZE), Color("2a2a4e"))
