extends CanvasLayer

@onready var label := $CurrentExercise
@onready var button_s := $Buttons/SquatButton
@onready var button_b := $Buttons/BenchButton
@onready var button_d := $Buttons/DeadliftButton

func _ready():
	update_label()

func _on_squat_button_pressed() -> void:
	_change_lift("squat")

func _on_bench_button_pressed() -> void:
	_change_lift("bench")

func _on_deadlift_button_pressed() -> void:
	_change_lift("deadlift")

func _change_lift(lift: String):
	PlayerData.current_lift = lift
	update_label()

func update_label():
	match PlayerData.current_lift:
		"squat":
			label.text = "Currently Squatting"
		"bench":
			label.text = "Currently Benching"
		"deadlift":
			label.text = "Currently Deadlifting"
