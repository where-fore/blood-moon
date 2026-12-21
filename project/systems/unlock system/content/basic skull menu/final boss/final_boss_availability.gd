extends UnlockScriptAvailability

func setup_signals() -> void:
	BasicEvents.supply_add.connect(check_to_send)

func check_to_send(supply:Supply, _unused_change:int) -> void:
	if supply.name == SupplyNames.Names.SKULLS and Economy.get_amount(supply) >= 15:
		available_now.emit()
