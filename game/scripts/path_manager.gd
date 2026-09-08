extends Node
class_name PathManager

@export var board_path: Array[Vector2] = []

# TODO(GDD): Safe-Zonen-Definitionen hier einfuegen.
# TODO(GDD): Wartungs-Felder-Definitionen hier einfuegen.

func get_field_position(index: int) -> Vector2:
	if index < 0 or index >= board_path.size():
		return Vector2.ZERO
	return board_path[index]

func _input(event: InputEvent) -> void:
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		var mouse_pos := get_viewport().get_mouse_position()
		print("Neues Feld bei: Vector2(%s, %s)" % [mouse_pos.x, mouse_pos.y])
