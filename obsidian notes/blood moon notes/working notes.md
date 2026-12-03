
- implement the custom unlock script functions
	- prob copy structure from lieutenant
		- tldr base class with blank functions and variables, managers learn to interact with those blank functions and variables, individual content inherits that base class and on init fills out the variables and functions as desired. that makes the content, a database manager instantiates it all and holds it in memory, and divulges copies when requested
		- would be nice to have the database autocomplete valid id's? i guess just an @export? but it's not a resource
	- i think that's all unecessary actually, look at unlock menu - just have a unlockBehaviour script that gets instantiated to a node and is @exported onto the resource
	- try to get one that doubles xp per kill


then from there:
- have a "win game" unlock
- have a "stronger enemies" unlock (that reward more like magic archery)
- do something about the gamefeel of the death animations/new combat button? maybe the "start combat" button makes you select an enemy, instead of a greyed out button. more physical less interface friction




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