extends PanelContainer
class_name CityPanel

var _label := Label.new()

func _ready() -> void:
	custom_minimum_size = Vector2(300, 300)
	_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	add_child(_label)

func render_city(city: Dictionary) -> void:
	if city.is_empty():
		_label.text = "No city selected."
		return
	_label.text = "City: %s\nOwner: %s\nTroops: %d\nGold: %d\nFood: %d\nTraining: %d" % [
		str(city["name"]), str(city["force_id"]), int(city["troops"]), int(city["gold"]), int(city["food"]), int(city["training"])
	]
