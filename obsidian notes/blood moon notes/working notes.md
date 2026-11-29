
- ideally also have the xp submenu button only appear after you've gotten some xp?
- have the reward cost increase, exponentially perhaps
	- ideally based on heuristics on the content unlock class itself
- have the buttons have tooltips
	- ideally pulled from the content itself



supply_changed.name returns the enum index, not the stringname
	probably change the autoload to "supplies", the enum to nameEnum, and the names dictionary to names? there's got to be an idiomatic way, look it up
		a static dictionary probably provides the autocomplete i want
		why the hell do enums exist
	can have a global function that takes enums and a dictionary of int->string and spits out the string for the enum index
		i guess that's really just `Stats.Names[enum_index]`



there's a bug in the combat window, you seem to be able to start combat during the death animation despite the button being greyed out. can reproduce by spamming the combat button during death animation, and can crash the game by increasing the combat time scale enough to make a hit land while there's no enemy spawned in yet
- fix the crash when landing a hit with no enemy - that's just unsafe, even if i fix the cause
- fix the button working sometimes when it's not supposed to
	- match the visuals with it working at least
also if you time scale up too fast, the death animation sorta breaks?


`if bonus_stat == Stats.Names.ATTACK_SPEED_MULTIPLIER: text_to_send += "%"`
would be nice if that stats themselves have some sort of descriptor or flag? get_stat_display_name?
- maybe just a global helper function? it at least shouldn't be handled individually by the tooltip maker i don't think
