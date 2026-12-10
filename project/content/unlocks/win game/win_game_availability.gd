extends UnlockScriptAvailability

func setup_signals() -> void:
	BasicEvents.supply_add.connect(check_to_send)

func check_to_send(supply:Supply, _unused_change:int) -> void:
	if supply.name == SupplyNames.Names.XP and Economy.get_amount(supply) >= 100:
		available_now.emit()
