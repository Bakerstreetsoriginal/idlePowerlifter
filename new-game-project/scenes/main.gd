extends Node2D

func _on_area_2d_input_event(_viewport: Node, event: InputEvent, _shape_idx: int) -> void:
	if event.is_action("tap") and event.is_pressed():
		PlayerData.add_exp(1, PlayerData.current_lift)
		print(PlayerData.lifts[PlayerData.current_lift]["xp"])
