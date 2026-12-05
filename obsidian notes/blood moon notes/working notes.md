
then from there:
- have a "win game" unlock
	- have a "you win" screen, starting disabled
	- have a signal called by an unlock script to play that?
	- maybe have a pause or stop function on other things (like current combat) and have them cease
- have a "stronger enemies" unlock (that reward more like magic archery)
	- create new premade enemy scene
		- should these be resources?
	- have combatmanager listen for a new_enemy signal
	- replace the enemy_base_scene with new_enemy base scene/script
	- ideally these guys don't have manually set-in-editor rewards, it's a balancedata thing
- do something about the gamefeel of the death animations/new combat button? maybe the "start combat" button makes you select an enemy, instead of a greyed out button. more physical less interface friction
	- imagining a grid of enemies, can click to see stats, or click combat then on them to battle them specifically?




there's a bug in the combat window, you seem to be able to start combat during the death animation despite the button being greyed out. can reproduce by spamming the combat button during death animation, and can crash the game by increasing the combat time scale enough to make a hit land while there's no enemy spawned in yet
- fix the crash when landing a hit with no enemy - that's just unsafe, even if i fix the cause
	- probably don't progress the turn if no target? when attacking, check if target exists?
		- not sure how to get it to recheck targets.. maybe if told to attack without a target send a signal back out that combats fucked which resets it?
- fix the button working sometimes when it's not supposed to
	- match the visuals with it working at least
also if you time scale up too fast, the death animation sorta breaks?

 
`if bonus_stat == Stats.Names.ATTACK_SPEED_MULTIPLIER: text_to_send += "%"`
having to manually add the percentage sign to certain attributes will be forgotten somewhere, i'd like it to be programmatic
- would be nice if that stats themselves have some sort of descriptor or flag? get_stat_display_name?
- maybe just a global helper function? not sure the generalized use case, but maybe once i have a second use case i can find the common thread

currently using 1.5 exponential factor manually set in 3 unlocks, would like Balance_Data equivalent
- probably in BalanceData have an enum with basic frameworks (exponential gradual 1.5, linear cost=initial_cost, exponential insane 2.5, etc) - and pick from those with resource, or custom