extends UnlockMenuActivationTrigger

var activated_once:bool = false

func setup() -> void:
	UiEvents.supply_updated.connect(check_if_should_activate)

func check_if_should_activate(supply_updated:Supply) -> void:
	if not activated_once:
		if supply_updated.name == SupplyNames.Names.SKULLS and Economy.supplies[supply_updated] >= 5:
			activated_once = true
			activate_menu.emit()
