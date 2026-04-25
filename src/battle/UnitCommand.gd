extends RefCounted
class_name UnitCommand

enum CommandType { MOVE, ATTACK, RETREAT }

var command_type: CommandType = CommandType.MOVE
var target_cell: Vector2i = Vector2i.ZERO
var waypoint_queue: Array[Vector2i] = []
var target_unit_id: String = ""

static func move_to(cell: Vector2i, waypoints: Array[Vector2i] = []) -> UnitCommand:
	var cmd := UnitCommand.new()
	cmd.command_type = CommandType.MOVE
	cmd.target_cell = cell
	cmd.waypoint_queue = waypoints.duplicate()
	return cmd
