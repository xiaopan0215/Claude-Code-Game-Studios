class_name PieceData
extends RefCounted

var cells: Array[Vector2i] = []
var color: Color = Color.WHITE


static func create(shape_cells: Array, shape_color: Color) -> PieceData:
	var p := PieceData.new()
	for c in shape_cells:
		p.cells.append(c)
	p.color = shape_color
	return p


static func all_shapes() -> Array[Dictionary]:
	return [
		{"cells": [Vector2i(0,0), Vector2i(1,0), Vector2i(2,0), Vector2i(3,0)], "color": Color("00e5ff")},  # I horizontal
		{"cells": [Vector2i(0,0), Vector2i(0,1), Vector2i(0,2), Vector2i(0,3)], "color": Color("00e5ff")},  # I vertical
		{"cells": [Vector2i(0,0), Vector2i(1,0), Vector2i(0,1), Vector2i(1,1)], "color": Color("ffea00")},  # O
		{"cells": [Vector2i(0,0), Vector2i(1,0), Vector2i(2,0)], "color": Color("ff6d00")},                 # L3 horizontal
		{"cells": [Vector2i(0,0), Vector2i(0,1), Vector2i(0,2)], "color": Color("ff6d00")},                 # L3 vertical
		{"cells": [Vector2i(0,0), Vector2i(1,0), Vector2i(1,1)], "color": Color("76ff03")},                 # L shape
		{"cells": [Vector2i(0,0), Vector2i(0,1), Vector2i(1,1)], "color": Color("76ff03")},                 # L shape rotated
		{"cells": [Vector2i(0,0), Vector2i(1,0), Vector2i(0,1)], "color": Color("d500f9")},                 # reverse L
		{"cells": [Vector2i(1,0), Vector2i(0,1), Vector2i(1,1)], "color": Color("d500f9")},                 # reverse L rotated
		{"cells": [Vector2i(0,0), Vector2i(1,0), Vector2i(2,0), Vector2i(0,1), Vector2i(0,2)], "color": Color("ff1744")},  # big L
		{"cells": [Vector2i(0,0), Vector2i(1,0), Vector2i(2,0), Vector2i(2,1), Vector2i(2,2)], "color": Color("ff1744")},  # big L mirror
		{"cells": [Vector2i(0,0)], "color": Color("ffffff")},                                                # dot
		{"cells": [Vector2i(0,0), Vector2i(1,0)], "color": Color("18ffff")},                                 # domino H
		{"cells": [Vector2i(0,0), Vector2i(0,1)], "color": Color("18ffff")},                                 # domino V
		{"cells": [Vector2i(0,0), Vector2i(1,0), Vector2i(2,0), Vector2i(0,1), Vector2i(1,1), Vector2i(2,1), Vector2i(0,2), Vector2i(1,2), Vector2i(2,2)], "color": Color("ffd600")},  # 3x3
		{"cells": [Vector2i(0,0), Vector2i(1,0), Vector2i(0,1), Vector2i(1,1), Vector2i(0,2), Vector2i(1,2)], "color": Color("00e676")},  # 2x3
		{"cells": [Vector2i(0,0), Vector2i(1,0), Vector2i(2,0), Vector2i(0,1), Vector2i(1,1), Vector2i(2,1)], "color": Color("00e676")},  # 3x2
		{"cells": [Vector2i(1,0), Vector2i(0,1), Vector2i(1,1), Vector2i(2,1)], "color": Color("e040fb")},   # T shape
		{"cells": [Vector2i(0,0), Vector2i(1,0), Vector2i(2,0), Vector2i(3,0), Vector2i(4,0)], "color": Color("00b0ff")},  # I5 horizontal
		{"cells": [Vector2i(0,0), Vector2i(0,1), Vector2i(0,2), Vector2i(0,3), Vector2i(0,4)], "color": Color("00b0ff")},  # I5 vertical
	]


static func random_piece() -> PieceData:
	var shapes := all_shapes()
	var shape: Dictionary = shapes[randi() % shapes.size()]
	return PieceData.create(shape["cells"], shape["color"])
