
the current question is:
what am i trying to test?

i can simply clone magic archery to fair effect - add stronger enemies, progression tracks, the works

i can try my weird time stuff, which i do think is cool, but is maybe "scope-creep" territory

i can try the more rogue-like build optimization path, add more depth to the combat system, again scope worries nag me




unlockdata should probably have a "one-time" feature - once unlocked, do it's stuff, then delete from menu etc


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


the popup ui thing isn't constrained to screen size, i know it's temporary but i really do need it to be (eg. type a really long description and it all clips out)