
- ~~have a "win game" unlock~~
	- ~~have a "you win" screen, starting disabled~~
	- ~~have a signal called by an unlock script to play that?~~
	- maybe have a pause or stop function on other things (like current combat) and have them cease

- have a "stronger enemies" unlock (that reward more like magic archery)
	- prob have a new submenu here, skull icon or similar
		- maybe get two resources for killing skeletons, skulls and xp, skulls for enemies?
	- create new premade enemy scene
		- should these be resources?
	- have combatmanager listen for a new_enemy signal
	- replace the enemy_base_scene with new_enemy base scene/script
	- ideally these guys don't have manually set-in-editor rewards, it's a balancedata thing

- do something about the gamefeel of the death animations/new combat button? maybe the "start combat" button makes you select an enemy, instead of a greyed out button. more physical less interface friction
	- imagining a grid of enemies, can click to see stats, or click combat then on them to battle them specifically?

would be good if certain unlocks within the menu had unlock behaviours too, not just the menu as a whole
- the "win game" button probably shouldn't unlock until.. something?

would be neat to have a super strong enemy that you can unlock before you can beat, and beating it "wins" the game (later of course it's just an unlock, but some sort of obstacle to work towards/to strategize against)
- frost armor (stuns for 1s when hit), retaliation (hits back when hit); anti speed
- only fun if you have options/loadouts, not just sunk costs from leveling up

having the xp gain be a pick-from-three instead of a menu seems like a good call

 
`if bonus_stat == Stats.Names.ATTACK_SPEED_MULTIPLIER: text_to_send += "%"`
having to manually add the percentage sign to certain attributes will be forgotten somewhere, i'd like it to be programmatic
- would be nice if that stats themselves have some sort of descriptor or flag? get_stat_display_name?
- maybe just a global helper function? not sure the generalized use case, but maybe once i have a second use case i can find the common thread

currently using 1.5 exponential factor manually set in 3 unlocks, would like Balance_Data equivalent
- probably in BalanceData have an enum with basic frameworks (exponential gradual 1.5, linear cost=initial_cost, exponential insane 2.5, etc) - and pick from those with resource, or custom


scrolling text as a class + resource data instead of one script would be great, for the game-win scroll