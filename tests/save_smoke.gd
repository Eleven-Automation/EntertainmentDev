extends SceneTree

const SaveService := preload("res://src/core/SaveService.gd")

func _init() -> void:
	var save := SaveService.new()
	var payload := {"k": 1, "cities": [{"id": "a"}]}
	assert(save.save_state(payload))
	var loaded := save.load_state()
	assert(loaded.get("k", 0) == 1)
	quit(0)
