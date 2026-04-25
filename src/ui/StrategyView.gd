extends Control
class_name StrategyView

signal command_triggered(command_name: String)

const WorldMap := preload("res://src/map/WorldMap.gd")
const CityPanel := preload("res://src/ui/CityPanel.gd")
const CommandPanel := preload("res://src/ui/CommandPanel.gd")

var status_label := Label.new()
var map_view := WorldMap.new()
var city_panel := CityPanel.new()
var command_panel := CommandPanel.new()

func _ready() -> void:
	anchor_right = 1.0
	anchor_bottom = 1.0

	status_label.position = Vector2(18, 12)
	add_child(status_label)

	map_view.position = Vector2(12, 42)
	map_view.custom_minimum_size = Vector2(1050, 700)
	add_child(map_view)

	city_panel.position = Vector2(1120, 80)
	add_child(city_panel)

	command_panel.position = Vector2(12, 780)
	command_panel.command_selected.connect(func(cmd: String) -> void: command_triggered.emit(cmd))
	add_child(command_panel)

func render(game_state) -> void:
	status_label.text = "Year %d / Month %d / Player %s" % [game_state.year, game_state.month, game_state.current_force_id]
	map_view.render_map(game_state.cities, game_state.forces, game_state.selected_city_id)
	city_panel.render_city(game_state.get_city(game_state.selected_city_id))
