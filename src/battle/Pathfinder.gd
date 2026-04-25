extends RefCounted
class_name Pathfinder

func build_path(start: Vector2i, destination: Vector2i, waypoints: Array[Vector2i] = []) -> Array[Vector2i]:
	var full := [start]
	for waypoint in waypoints:
		full.append(waypoint)
	full.append(destination)
	return full

func assign_group_destinations(destination: Vector2i, unit_count: int) -> Array[Vector2i]:
	var spots: Array[Vector2i] = []
	for i in unit_count:
		spots.append(destination + Vector2i(i % 2, i / 2))
	return spots
