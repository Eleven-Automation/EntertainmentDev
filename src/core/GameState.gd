extends RefCounted
class_name GameState

signal state_changed

var year: int = 190
var month: int = 1
var current_force_id: String = ""
var forces: Array = []
var cities: Array = []
var officers: Array = []
var selected_city_id: String = ""

func load_from_scenario(data: Dictionary) -> void:
	year = int(data.get("year", 190))
	month = int(data.get("month", 1))
	current_force_id = str(data.get("current_force_id", ""))
	forces = data.get("forces", []).duplicate(true)
	cities = data.get("cities", []).duplicate(true)
	officers = data.get("officers", []).duplicate(true)
	if cities.size() > 0:
		selected_city_id = str(cities[0]["id"])
	state_changed.emit()

func next_month() -> void:
	month += 1
	if month > 12:
		month = 1
		year += 1
	state_changed.emit()

func get_city(city_id: String) -> Dictionary:
	for city in cities:
		if str(city["id"]) == city_id:
			return city
	return {}

func update_city(updated_city: Dictionary) -> void:
	for i in cities.size():
		if str(cities[i]["id"]) == str(updated_city["id"]):
			cities[i] = updated_city
			state_changed.emit()
			return

func to_dict() -> Dictionary:
	return {
		"year": year,
		"month": month,
		"current_force_id": current_force_id,
		"forces": forces,
		"cities": cities,
		"officers": officers,
		"selected_city_id": selected_city_id,
	}

func from_dict(data: Dictionary) -> void:
	year = int(data.get("year", 190))
	month = int(data.get("month", 1))
	current_force_id = str(data.get("current_force_id", ""))
	forces = data.get("forces", []).duplicate(true)
	cities = data.get("cities", []).duplicate(true)
	officers = data.get("officers", []).duplicate(true)
	selected_city_id = str(data.get("selected_city_id", ""))
	state_changed.emit()

func player_has_lost() -> bool:
	for city in cities:
		if str(city["force_id"]) == current_force_id:
			return false
	return true

func player_has_won() -> bool:
	for city in cities:
		if str(city["force_id"]) != current_force_id:
			return false
	return cities.size() > 0
