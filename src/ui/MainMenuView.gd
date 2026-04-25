extends Control
class_name MainMenuView

signal start_game_requested
signal continue_game_requested
signal quit_requested

func _ready() -> void:
	var root := VBoxContainer.new()
	root.anchor_right = 1.0
	root.anchor_bottom = 1.0
	root.size_flags_horizontal = Control.SIZE_SHRINK_CENTER
	root.size_flags_vertical = Control.SIZE_SHRINK_CENTER
	root.position = Vector2(640, 260)

	var title := Label.new()
	title.text = "EmpireFrontier"
	title.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	root.add_child(title)

	root.add_child(_make_button("New Game", start_game_requested))
	root.add_child(_make_button("Continue", continue_game_requested))
	root.add_child(_make_button("Quit", quit_requested))
	add_child(root)

func _make_button(text: String, sig: Signal) -> Button:
	var button := Button.new()
	button.text = text
	button.custom_minimum_size = Vector2(280, 42)
	button.pressed.connect(func() -> void: sig.emit())
	return button
