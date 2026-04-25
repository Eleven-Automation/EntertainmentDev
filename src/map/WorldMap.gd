extends Control
class_name WorldMap

signal city_selected(city_id: String)
signal city_right_clicked(city_id: String)

var _city_buttons: Dictionary = {}

func render_map(cities: Array, forces: Array, selected_city_id: String) -> void:
	for child in get_children():
		child.queue_free()
	_city_buttons.clear()

	var force_colors := {}
	for force in forces:
		force_colors[str(force["id"])] = Color.from_string(str(force["color"]), Color.WHITE)

	for city in cities:
		var button := Button.new()
		button.text = str(city["name"])
		button.position = Vector2(float(city["x"]), float(city["y"]))
		button.size = Vector2(96, 36)
		button.modulate = force_colors.get(str(city["force_id"]), Color.WHITE)
		if str(city["id"]) == selected_city_id:
			button.theme_type_variation = "FlatButton"
		var cid := str(city["id"])
		button.pressed.connect(func() -> void: city_selected.emit(cid))
		button.gui_input.connect(func(event: InputEvent) -> void:
			if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_RIGHT and event.pressed:
				city_right_clicked.emit(cid)
		)
		add_child(button)
		_city_buttons[cid] = button
