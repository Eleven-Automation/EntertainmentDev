extends RefCounted
class_name GameDatabase

const DefaultScenario := preload("res://src/data/default_scenario.gd")

func load_default_scenario() -> Dictionary:
	return DefaultScenario.build()
