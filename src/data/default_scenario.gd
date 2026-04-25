extends RefCounted
class_name DefaultScenario

static func build() -> Dictionary:
	return {
		"year": 190,
		"month": 1,
		"current_force_id": "wei",
		"forces": [
			{"id": "wei", "name": "North Union", "color": "#4d7fe6"},
			{"id": "wu", "name": "River League", "color": "#e67f4d"},
			{"id": "shu", "name": "Western Pact", "color": "#66cc66"},
		],
		"cities": [
			{"id": "ye", "name": "Ye", "force_id": "wei", "x": 300, "y": 220, "troops": 7000, "gold": 1000, "food": 9000, "training": 60, "neighbors": ["xu", "luo"]},
			{"id": "xu", "name": "Xu", "force_id": "wei", "x": 500, "y": 300, "troops": 6000, "gold": 900, "food": 7000, "training": 55, "neighbors": ["ye", "luo", "jian"]},
			{"id": "luo", "name": "Luo", "force_id": "shu", "x": 700, "y": 320, "troops": 6500, "gold": 900, "food": 6500, "training": 55, "neighbors": ["ye", "xu", "cheng"]},
			{"id": "jian", "name": "Jian", "force_id": "wu", "x": 820, "y": 520, "troops": 6800, "gold": 1100, "food": 8200, "training": 65, "neighbors": ["xu", "cheng"]},
			{"id": "cheng", "name": "Cheng", "force_id": "shu", "x": 560, "y": 540, "troops": 6200, "gold": 950, "food": 7800, "training": 58, "neighbors": ["luo", "jian"]},
		],
		"officers": [
			{"id": "o_wei_1", "name": "Han Jun", "force_id": "wei", "city_id": "ye", "war": 80, "int": 72, "pol": 68, "loyalty": 90},
			{"id": "o_wu_1", "name": "Mu Lan", "force_id": "wu", "city_id": "jian", "war": 77, "int": 70, "pol": 74, "loyalty": 88},
			{"id": "o_shu_1", "name": "Yan Bo", "force_id": "shu", "city_id": "luo", "war": 79, "int": 76, "pol": 71, "loyalty": 91},
		],
	}
