extends HBoxContainer
class_name CommandPanel

signal command_selected(command_name: String)

func _ready() -> void:
	var commands := ["develop", "recruit", "train", "battle", "end_turn", "save"]
	for cmd in commands:
		var button := Button.new()
		button.text = cmd.capitalize()
		button.pressed.connect(_emit_command.bind(cmd))
		add_child(button)

func _emit_command(command_name: String) -> void:
	command_selected.emit(command_name)
