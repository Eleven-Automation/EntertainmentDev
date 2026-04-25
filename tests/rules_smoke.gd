extends SceneTree

const Rules := preload("res://src/core/Rules.gd")

func _init() -> void:
	var rules := Rules.new()
	var city := {"gold": 200, "food": 1000, "troops": 5000, "training": 40}
	var after := rules.apply_develop(city)
	assert(after.food > 1000)
	assert(after.gold < 200)
	quit(0)
