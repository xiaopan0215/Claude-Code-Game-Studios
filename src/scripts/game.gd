extends Node2D

@onready var game_manager: GameManager = $GameManager
@onready var game_board: GameBoard = $GameBoard
@onready var piece_tray: PieceTray = $PieceTray
@onready var score_label: Label = $UI/ScoreLabel
@onready var best_label: Label = $UI/BestLabel
@onready var game_over_panel: Panel = $UI/GameOverPanel
@onready var final_score_label: Label = $UI/GameOverPanel/FinalScoreLabel
@onready var restart_button: Button = $UI/GameOverPanel/RestartButton

var dragging: bool = false
var drag_piece_index: int = -1
var drag_piece: PieceData = null


func _ready() -> void:
	game_manager.score_changed.connect(_on_score_changed)
	game_manager.game_over.connect(_on_game_over)
	game_manager.pieces_refreshed.connect(_on_pieces_refreshed)
	game_manager.piece_used.connect(_on_piece_used)
	game_manager.lines_cleared.connect(_on_lines_cleared)
	restart_button.pressed.connect(_on_restart)
	game_over_panel.visible = false
	game_manager.start_new_game()
	_update_best_label()


func _input(event: InputEvent) -> void:
	if game_manager.is_game_over:
		return

	if event is InputEventScreenTouch:
		if event.pressed:
			_try_start_drag(event.position)
		else:
			_try_end_drag(event.position)

	elif event is InputEventScreenDrag:
		if dragging:
			_update_drag(event.position)


func _try_start_drag(pos: Vector2) -> void:
	var local_pos: Vector2 = pos - piece_tray.global_position
	var idx: int = piece_tray.get_piece_index_at(local_pos)
	if idx >= 0:
		drag_piece = game_manager.get_piece(idx)
		if drag_piece != null:
			dragging = true
			drag_piece_index = idx


func _update_drag(pos: Vector2) -> void:
	if drag_piece == null:
		return
	var grid_pos: Vector2i = game_board.screen_to_grid(pos)
	var cells: Array[Vector2i] = []
	for cell in drag_piece.cells:
		cells.append(Vector2i(grid_pos.x + cell.x, grid_pos.y + cell.y))
	var valid: bool = game_manager.grid.can_place_piece(drag_piece, grid_pos.x, grid_pos.y)
	game_board.set_highlight(cells, valid)


func _try_end_drag(pos: Vector2) -> void:
	game_board.clear_highlight()
	if not dragging or drag_piece == null:
		dragging = false
		return

	var grid_pos: Vector2i = game_board.screen_to_grid(pos)
	if game_manager.try_place_piece(drag_piece_index, grid_pos.x, grid_pos.y):
		game_board.place_piece_visual(drag_piece, grid_pos.x, grid_pos.y)

	dragging = false
	drag_piece = null
	drag_piece_index = -1


func _on_score_changed(new_score: int) -> void:
	score_label.text = str(new_score)


func _on_game_over(final_score: int) -> void:
	game_over_panel.visible = true
	final_score_label.text = "Score: %d" % final_score
	_update_best_label()


func _on_pieces_refreshed() -> void:
	piece_tray.display_pieces(game_manager.current_pieces)


func _on_piece_used(index: int) -> void:
	piece_tray.hide_piece(index)


func _on_lines_cleared(lines: Dictionary) -> void:
	game_board.clear_lines_visual(lines)


func _on_restart() -> void:
	game_over_panel.visible = false
	game_board.reset_colors()
	game_manager.start_new_game()


func _update_best_label() -> void:
	best_label.text = "Best: %d" % game_manager.best_score
