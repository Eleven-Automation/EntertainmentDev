extends RefCounted
class_name BattleInputController

const UnitCommand := preload("res://src/battle/UnitCommand.gd")

var selection
var pathfinder

func _init(selection_ref, pathfinder_ref) -> void:
	selection = selection_ref
	pathfinder = pathfinder_ref

func create_move_commands(destination: Vector2i, append_waypoint: bool = false) -> Dictionary:
	var commands := {}
	var selected := selection.get_all()
	var targets := pathfinder.assign_group_destinations(destination, selected.size())
	for i in selected.size():
		var unit_id := selected[i]
		var target := targets[i]
		var waypoint_list: Array[Vector2i] = []
		if append_waypoint:
			waypoint_list = [destination]
		commands[unit_id] = UnitCommand.move_to(target, waypoint_list)
	return commands
