extends RefCounted
class_name BattleSelection

var selected_unit_ids: Array[String] = []

func clear() -> void:
	selected_unit_ids.clear()

func select_single(unit_id: String) -> void:
	selected_unit_ids = [unit_id]

func toggle(unit_id: String) -> void:
	if selected_unit_ids.has(unit_id):
		selected_unit_ids.erase(unit_id)
	else:
		selected_unit_ids.append(unit_id)

func get_all() -> Array[String]:
	return selected_unit_ids.duplicate()
