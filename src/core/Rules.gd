extends RefCounted
class_name Rules

func apply_develop(city: Dictionary) -> Dictionary:
	city.gold = max(0, city.gold - 100)
	city.food += 400
	return city

func apply_recruit(city: Dictionary) -> Dictionary:
	if city.gold < 150:
		return city
	city.gold -= 150
	city.troops += 600
	return city

func apply_train(city: Dictionary) -> Dictionary:
	city.training = min(100, city.training + 8)
	return city

func estimate_damage(attacker: Dictionary, defender: Dictionary) -> int:
	var a := int(attacker.get("troops", 0))
	var d := int(defender.get("troops", 0))
	return max(250, int((a * 0.12) - (d * 0.03)))
