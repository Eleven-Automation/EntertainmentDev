extends RefCounted
class_name AITurnController

func run_ai_turn(game_state, rules) -> void:
	for city in game_state.cities:
		if str(city["force_id"]) == game_state.current_force_id:
			continue
		if int(city["gold"]) >= 150:
			city = rules.apply_recruit(city)
		else:
			city = rules.apply_develop(city)
		game_state.update_city(city)
