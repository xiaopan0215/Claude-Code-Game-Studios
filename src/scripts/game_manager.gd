class_name GameManager
extends Node

signal score_changed(new_score: int)
signal game_over(final_score: int)
signal pieces_refreshed
signal piece_used(index: int)
signal lines_cleared(lines: Dictionary)

var grid: GridData = GridData.new()
var current_pieces: Array = []  # Array of PieceData (nullable)
var pieces_remaining: int = 0
var score: int = 0
var best_score: int = 0
var is_game_over: bool = false

const SCORE_PER_CELL: int = 10
const BONUS_PER_LINE: int = 100


func _ready() -> void:
	_load_best_score()


func start_new_game() -> void:
	grid.clear()
	score = 0
	is_game_over = false
	score_changed.emit(score)
	_generate_pieces()


func get_piece(index: int) -> PieceData:
	if index < 0 or index >= current_pieces.size():
		return null
	return current_pieces[index]


func try_place_piece(piece_index: int, grid_x: int, grid_y: int) -> bool:
	if is_game_over:
		return false
	var piece: PieceData = get_piece(piece_index)
	if piece == null:
		return false
	if not grid.can_place_piece(piece, grid_x, grid_y):
		return false

	grid.place_piece(piece, grid_x, grid_y)
	score += piece.cells.size() * SCORE_PER_CELL
	current_pieces[piece_index] = null
	piece_used.emit(piece_index)
	pieces_remaining -= 1

	var full_lines: Dictionary = grid.get_full_lines()
	if full_lines["rows"].size() > 0 or full_lines["cols"].size() > 0:
		var cleared: int = grid.clear_lines(full_lines)
		score += cleared * BONUS_PER_LINE
		lines_cleared.emit(full_lines)

	score_changed.emit(score)

	if pieces_remaining <= 0:
		_generate_pieces()

	_check_game_over()
	return true


func _generate_pieces() -> void:
	current_pieces.clear()
	for i in 3:
		current_pieces.append(PieceData.random_piece())
	pieces_remaining = 3
	pieces_refreshed.emit()


func _check_game_over() -> void:
	var remaining: Array[PieceData] = []
	for p in current_pieces:
		if p != null:
			remaining.append(p)
	if remaining.is_empty():
		return
	if not grid.can_place_any(remaining):
		is_game_over = true
		if score > best_score:
			best_score = score
			_save_best_score()
		game_over.emit(score)


func _load_best_score() -> void:
	if FileAccess.file_exists("user://best_score.dat"):
		var f := FileAccess.open("user://best_score.dat", FileAccess.READ)
		if f:
			best_score = f.get_32()


func _save_best_score() -> void:
	var f := FileAccess.open("user://best_score.dat", FileAccess.WRITE)
	if f:
		f.store_32(best_score)
