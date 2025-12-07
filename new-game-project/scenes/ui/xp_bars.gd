extends CanvasLayer

@onready var squat_label := $VBoxContainer/SquatContainer/HBoxContainer/Label_Purpose
@onready var squat_level := $VBoxContainer/SquatContainer/HBoxContainer/LevelLabel
@onready var squat_bar := $VBoxContainer/SquatContainer/SquatBar

@onready var bench_label := $VBoxContainer/BenchContainer/HBoxContainer/Label_Purpose
@onready var bench_level := $VBoxContainer/BenchContainer/HBoxContainer/LevelLabel
@onready var bench_bar := $VBoxContainer/BenchContainer/BenchBar

@onready var dl_label := $VBoxContainer/DeadliftContainer/HBoxContainer/Label_Purpose
@onready var dl_level := $VBoxContainer/DeadliftContainer/HBoxContainer/LevelLabel
@onready var dl_bar := $VBoxContainer/DeadliftContainer/DeadliftBar

func _process(_delta):
	update_bars()

func update_bars():
	var lifts = PlayerData.lifts

	# Squat
	squat_label.text = "Squat"
	squat_level.text = "Lvl %d" % [lifts["squat"]["strength"]]
	squat_bar.max_value = lifts["squat"]["threshold"]
	squat_bar.value = lifts["squat"]["xp"]

	# Bench
	bench_label.text = "Bench"
	bench_level.text = "Lvl %d" % [lifts["bench"]["strength"]]
	bench_bar.max_value = lifts["bench"]["threshold"]
	bench_bar.value = lifts["bench"]["xp"]

	# Deadlift
	dl_label.text = "Deadlift"
	dl_level.text = "Lvl %d" % [lifts["deadlift"]["strength"]]
	dl_bar.max_value = lifts["deadlift"]["threshold"]
	dl_bar.value = lifts["deadlift"]["xp"]
