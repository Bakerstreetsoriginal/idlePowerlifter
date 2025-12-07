extends Node

var lifts = {
	"squat": { "xp": 0, "strength": 0, "threshold": 10 },
	"bench":    { "xp": 0, "strength": 0, "threshold": 10 },
	"deadlift":    { "xp": 0, "strength": 0, "threshold": 10 },
}
@export var current_lift: String = "squat"

func add_exp(amount: int, lift: String):
	if !lifts.has(lift):
		push_warning("Unknown lift: " + lift)
		return
	
	lifts[lift].xp += amount
	_lvl_up_validation(lift)

func _lvl_up_validation(lift: String):
	var data = lifts[lift]

	if data.xp >= data.threshold:
		data.strength += 1
		data.xp = 0
		data.threshold = int(data.threshold * 1.1)
		print(lift, "level up! Strength:", data.strength)
