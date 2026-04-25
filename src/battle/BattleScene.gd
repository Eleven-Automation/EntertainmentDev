extends Control
class_name BattleScene

signal battle_finished(attacker_won: bool)

const BattleSelection := preload("res://src/battle/BattleSelection.gd")
const Pathfinder := preload("res://src/battle/Pathfinder.gd")
const BattleInputController := preload("res://src/battle/BattleInputController.gd")

var _selection := BattleSelection.new()
var _pathfinder := Pathfinder.new()
var _input_controller := BattleInputController.new(_selection, _pathfinder)
var _units := {
	"player_1": {"troops": 3200, "cell": Vector2i(1, 1)},
	"enemy_1": {"troops": 3000, "cell": Vector2i(8, 5)},
}
var _info := Label.new()

func _ready() -> void:
	anchor_right = 1.0
	anchor_bottom = 1.0
	_info.position = Vector2(24, 24)
	_info.text = "Battle: Left click select, Right click move, Enter resolve."
	add_child(_info)
	_selection.select_single("player_1")

func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventKey and event.pressed and event.keycode == KEY_ENTER:
		_resolve_battle()
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_RIGHT:
		var grid := Vector2i(int(event.position.x / 64.0), int(event.position.y / 64.0))
		var commands := _input_controller.create_move_commands(grid, Input.is_key_pressed(KEY_SHIFT))
		_apply_commands(commands)

func _apply_commands(commands: Dictionary) -> void:
	for unit_id in commands.keys():
		if not _units.has(unit_id):
			continue
		var cmd = commands[unit_id]
		var path := _pathfinder.build_path(_units[unit_id].cell, cmd.target_cell, cmd.waypoint_queue)
		_units[unit_id].cell = path[path.size() - 1]
	_info.text = "Unit moved. Current cell: %s" % [str(_units["player_1"].cell)]

func _resolve_battle() -> void:
	var player_troops := _units["player_1"].troops
	var enemy_troops := _units["enemy_1"].troops
	battle_finished.emit(player_troops >= enemy_troops)
