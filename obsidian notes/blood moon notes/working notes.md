
- ideally also have the xp submenu button only appear after you've gotten some xp?
- have the reward cost increase, exponentially perhaps
	- ideally based on heuristics on the content unlock class itself





there's a bug in the combat window, you seem to be able to start combat during the death animation despite the button being greyed out. can reproduce by spamming the combat button during death animation, and can crash the game by increasing the combat time scale enough to make a hit land while there's no enemy spawned in yet
- fix the crash when landing a hit with no enemy - that's just unsafe, even if i fix the cause
- fix the button working sometimes when it's not supposed to
	- match the visuals with it working at least
also if you time scale up too fast, the death animation sorta breaks?

 
`if bonus_stat == Stats.Names.ATTACK_SPEED_MULTIPLIER: text_to_send += "%"`
having to manually add the percentage sign to certain attributes will be forgotten somewhere, i'd like it to be programmatic
- would be nice if that stats themselves have some sort of descriptor or flag? get_stat_display_name?
- maybe just a global helper function? not sure the generalized use case, but maybe once i have a second use case i can find the common thread
