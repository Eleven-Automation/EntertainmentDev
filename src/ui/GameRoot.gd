extends Control
class_name GameRoot

const GameDatabase := preload("res://src/data/GameDatabase.gd")
const GameState := preload("res://src/core/GameState.gd")
const Rules := preload("res://src/core/Rules.gd")
const SaveService := preload("res://src/core/SaveService.gd")
const AITurnController := preload("res://src/ai/AITurnController.gd")
const MainMenuView := preload("res://src/ui/MainMenuView.gd")
const StrategyView := preload("res://src/ui/StrategyView.gd")
const BattleScene := preload("res://src/battle/BattleScene.gd")

var _db := GameDatabase.new()
var _state := GameState.new()
var _rules := Rules.new()
var _save := SaveService.new()
var _ai := AITurnController.new()
var _main_menu: MainMenuView
var _strategy: StrategyView
var _battle: BattleScene

func _ready() -> void:
	anchor_right = 1.0
	anchor_bottom = 1.0
	_show_main_menu()

func _show_main_menu() -> void:
	_clear_views()
	_main_menu = MainMenuView.new()
	_main_menu.start_game_requested.connect(_on_new_game)
	_main_menu.continue_game_requested.connect(_on_continue_game)
	_main_menu.quit_requested.connect(func() -> void: get_tree().quit())
	add_child(_main_menu)

func _on_new_game() -> void:
	_state.load_from_scenario(_db.load_default_scenario())
	_show_strategy()

func _on_continue_game() -> void:
	var data := _save.load_state()
	if data.is_empty():
		_on_new_game()
		return
	_state.from_dict(data)
	_show_strategy()

func _show_strategy() -> void:
	_clear_views()
	_strategy = StrategyView.new()
	_strategy.command_triggered.connect(_on_command_triggered)
	_strategy.map_view.city_selected.connect(_on_city_selected)
	_strategy.map_view.city_right_clicked.connect(_on_city_right_clicked)
	add_child(_strategy)
	_refresh_strategy()

func _on_city_selected(city_id: String) -> void:
	_state.selected_city_id = city_id
	_refresh_strategy()

func _on_city_right_clicked(city_id: String) -> void:
	_state.selected_city_id = city_id
	_on_command_triggered("battle")

func _on_command_triggered(command_name: String) -> void:
	var city := _state.get_city(_state.selected_city_id)
	match command_name:
		"develop":
			_state.update_city(_rules.apply_develop(city))
		"recruit":
			_state.update_city(_rules.apply_recruit(city))
		"train":
			_state.update_city(_rules.apply_train(city))
		"save":
			_save.save_state(_state.to_dict())
		"battle":
			_show_battle()
			return
		"end_turn":
			_ai.run_ai_turn(_state, _rules)
			_state.next_month()
	if _state.player_has_lost() or _state.player_has_won():
		_show_main_menu()
	else:
		_refresh_strategy()

func _show_battle() -> void:
	_clear_views()
	_battle = BattleScene.new()
	_battle.battle_finished.connect(_on_battle_finished)
	add_child(_battle)

func _on_battle_finished(attacker_won: bool) -> void:
	if attacker_won:
		var city := _state.get_city(_state.selected_city_id)
		if not city.is_empty():
			city["force_id"] = _state.current_force_id
			_state.update_city(city)
	_show_strategy()

func _refresh_strategy() -> void:
	if _strategy != null:
		_strategy.render(_state)

func _clear_views() -> void:
	for child in get_children():
		child.queue_free()
