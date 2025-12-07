extends Node

var lifts = {
	"squat": { "xp": 0, "strength": 0, "threshold": 10 },
	"bench":    { "xp": 0, "strength": 0, "threshold": 10 },
	"deadlift":    { "xp": 0, "strength": 0, "threshold": 10 },
}
@export var current_lift: String = "squat"

# we can increment this variable to control the pace
var progression_stage: int = 0

func add_exp(amount: int, lift: String):
	if !lifts.has(lift):
		push_warning("Unknown lift: " + lift)
		return
	if lifts[lift].strength != 5 and progression_stage !=1:
		lifts[lift].xp += amount
		_lvl_up_validation(lift)
	else:
		print("Max strength reached for this phase")

func _lvl_up_validation(lift: String):
	var data = lifts[lift]

	# Stop leveling if progression is blocked
	if progression_stage == 1:
		print("Progression locked. Complete the event first!")
		return

	if data["xp"] >= data["threshold"]:
		# Cap at 5 during stage 0
		if data["strength"] >= 5 and progression_stage == 0:
			print(lift, "is capped at level 5 until the event!")
			data["xp"] = 0
			return

		# Normal level up
		data["strength"] += 1
		data["xp"] = 0
		data["threshold"] = int(data["threshold"] * 1.1)
		print(lift, "level up! Strength:", data["strength"])

		_check_progression_gate()
		
func _check_progression_gate():
	var s = lifts["squat"]["strength"]
	var b = lifts["bench"]["strength"]
	var d = lifts["deadlift"]["strength"]

	if progression_stage == 0 and s >= 5 and b >= 5 and d >= 5:
		print("All lifts are level 5! Event required!")
		progression_stage = 1
		
