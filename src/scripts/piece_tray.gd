class_name PieceTray
extends Node2D

const PREVIEW_CELL: int = 30
const SLOT_WIDTH: int = 160
const SLOT_COUNT: int = 3

var pieces: Array = []  # Array of PieceData (nullable)
var piece_visuals: Array = []  # Array of Node2D (nullable)


func display_pieces(new_pieces: Array) -> void:
	_clear_visuals()
	pieces = new_pieces.duplicate()
	for i in pieces.size():
		if pieces[i] != null:
			_create_visual(i, pieces[i])


func hide_piece(index: int) -> void:
	if index < piece_visuals.size() and piece_visuals[index] != null:
		piece_visuals[index].queue_free()
		piece_visuals[index] = null
	if index < pieces.size():
		pieces[index] = null


func get_piece_index_at(local_pos: Vector2) -> int:
	for i in SLOT_COUNT:
		if pieces.size() <= i or pieces[i] == null:
			continue
		var slot_center_x: float = i * SLOT_WIDTH + SLOT_WIDTH * 0.5
		if absf(local_pos.x - slot_center_x) < SLOT_WIDTH * 0.5 and absf(local_pos.y - 50) < 60:
			return i
	return -1


func _create_visual(index: int, piece: PieceData) -> void:
	var node := Node2D.new()

	var min_x: int = 0
	var max_x: int = 0
	var min_y: int = 0
	var max_y: int = 0
	for cell in piece.cells:
		min_x = mini(min_x, cell.x)
		max_x = maxi(max_x, cell.x)
		min_y = mini(min_y, cell.y)
		max_y = maxi(max_y, cell.y)

	var w: float = (max_x - min_x + 1) * PREVIEW_CELL
	var h: float = (max_y - min_y + 1) * PREVIEW_CELL
	var offset := Vector2(-w * 0.5, -h * 0.5)

	for cell in piece.cells:
		var cr := ColorRect.new()
		cr.size = Vector2(PREVIEW_CELL - 2, PREVIEW_CELL - 2)
		cr.position = offset + Vector2((cell.x - min_x) * PREVIEW_CELL + 1, (cell.y - min_y) * PREVIEW_CELL + 1)
		cr.color = piece.color
		node.add_child(cr)

	node.position = Vector2(index * SLOT_WIDTH + SLOT_WIDTH * 0.5, 50)
	add_child(node)

	while piece_visuals.size() <= index:
		piece_visuals.append(null)
	piece_visuals[index] = node


func _clear_visuals() -> void:
	for node in piece_visuals:
		if node != null and is_instance_valid(node):
			node.queue_free()
	piece_visuals.clear()
	pieces.clear()
