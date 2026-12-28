extends RewardScript

func activate() -> void:
	BasicEvents.won_game.emit()
