extends Node

const GameRoot := preload("res://src/ui/GameRoot.gd")

func _ready() -> void:
	var root := GameRoot.new()
	add_child(root)
