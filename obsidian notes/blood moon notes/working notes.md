




- game doesn't restart
	- probably reset the Town node? not actually sure on how to handle this...
	- give things that should reset a function, and have them listen for a gameflow.reset_game_elements call?
		- pros: lets me have whatever structure i want, and give everything unique functions on prestiging/resetting
		- cons: have to do each item manually
		- vs just delete and reinstantiate main scene
		- pros: ezpz resets everything, theoretically, except things explicitly marked as persistent
		- cons: no unique functions on prestige, no partial keeping, have to do manual prestige functions for some things which are persistent
	- hmmm i like each thing having unique elements in concept, but i'm not sure about my current one-shot structures. i have things that start active until used once, then disappear, and since they are gone they aren't listening to a reset signal...
		- one shot buttons - look at magic archery. "move to the city" is a one-time upgrade, but it just goes from available to unlocked. all upgrades are like that actually, they go from available to maxed, which makes resetting easy - just refill the "amount of times this can be unlocked" variable, the "current health" problem
		- hm everything that does this seems to populate itself on ready(), so it shouldn't be hard to call a setup() function again in the reset() function
		- some game logic things like current_hp or time_of_day will need to have a defined start and be reset to those
	so seems like go through most scripts and:
		- gather anything in ready() and put it in setup()
		- add a listen to the reset call
		- make a function that resets this thing, likely by clearing all children and recalling setup() for ui nodes, and something specific for game logic nodes

- skill tree doesn't do anything
	- ~~skill tree buttons function but aren't hooked up to anything~~
	- no content made yet, grab some basic ones in there
		- can do some basic stats, but it feels like i should port the lieutenant stat dictionary system? add a stats.names with an enum of stats?
			- eh i have to have the ui interpret every stat individually, so the dictionary is cool programmatically but doesn't really solve anything?
	- currently the architecture is when the button is pressed it does stuff - should probably only do stuff when you exit the menu (menu sees what's selected and fires just those?)
		- hm it feels right to only commit changes when you press "confirm talents" but i don't really see a reason to? surely they should be able to activate/deactivate on a whim?


combatants currently hold max_health as one stat, and the data holds base_health.
i want to be able to add and remove modifiers, while still being able to reference just current_max_health
- option 1: base, additive bonus, multiplicative bonus, final. each of the first three has a setter which calls to recalc. or final has a call to recalc before returning value?
- option 2: base, additive bonus array, multiplicative bonus array, final. the arrays hold pairs of values and sources, this way later i can mouse over max health and see it say (20 + 2{crown of kings} + 4{sword of strength}). or otherwise reference why it got bolstered
	- option 2 is better but requires more work, every bonus i add requires a unique key, and removing it requires finding that same unique key. not sure how to handle naming conflicts. not sure if the system will ever get complicated enough to use this

hm they also sorta handle stats weirdly. i don't when to call to recalculate. i think every stat should just recalculate itself when it gets updated? recalculating surely isn't expensive, so the current method of "wait to recalculate until i've got the whole stat array in" seems pointless


won game screen sometimes restarts text? may be related to the text finishing early bug...
- would be nice if it had some sort of animation or easter egg or something cool


damage to skeletons, and their tags, aren't visible on the ui. no damage numbers or combat log so no idea if it even does anything, unless you closely watch the health deplete
- this is 100% feature creep


sometimes click on the right hand side of the combat menu closes it? strange bug. not really a problem but indicative of larger problem of not understanding how the button clickbox works


have some testing commands: when im testing boss defeat logic, i've been setting boss hp to 1 in the actual data. this means i've currently committed a version of the game where the boss has 1 hp, so if i forgot to reset that and actually try to play i'll have a bug. i'd rather have a basic console command (q to set current enemy hp to 1) that not only i can reuse, but also doesn't interfere with regular gameplay. can eventually hide these behind a console or menu setting
- they should print "DEBUG: set enemy hp to 1" in the notifications or just top right or something


unlocking enemies should probably be an order, nastier->legendary->progenitor, not just kinda randomly becoming available? but i do like the idea of knowing what you're working towards... at least i should code a system to support chained unlocks because i will probably want that at some point
- maybe the unlock has an @export for "next-in-chain" which takes an unlock, and it sends that up to the menu when it gets unlocked?
	- but then in further links i can't see where its origin is...
- could do a convoluted signal chain, which is fine enough but kinda feels like hardcoding for nothing. i guess the above @export is as well. maybe unlock_chains autoload which tracks this progress, and individual unlocks listen for unlockChain.chain_progressed(StringName, int), and match stringName and int to their chain and step?
	- enums again baby


enemy ui hp resets before death animation plays
- maybe listen for a ui_event signal to change the text?



the boss ui combatant is death animating like the regular enemy one, and if you swap during it you can see the death animation
- can have a transition delay or whatever but this thing should not be animating
- this is because the ui combatant is always there listening, maybe there should be some sort of ui_active flag? or maybe it shouldn't exist until the screen is swapped to?
	- well i like the screen existing, preloading and all is seamless





get the new visuals in
- some sort of isometric map, with large/highlighted areas to click and do stuff (cave for combat, place for training?)
- ~~combat screen with choices of enemies~~
	- ~~not sure here. tabs with different previews? grid with small previews (just icons? and attack?) and clicking them takes you to them?~~
	- ~~probably write out all i have to see here then go from there~~
- ~~skill tree menu~~
- time passing, probably a moon (phases? more blood like?)
	- ramping weather effects would be cool but polish
- ~~a big enemy would be cool, full screen size not just a lil icon~~~



get some premise-writing in
- check out "he is coming" opening blurb
	- perhaps with a similar basic cutscene
- tldr apocalypse soon, found a time amulet, used it to try again
	- for editor work: probably have a "main game scene" which is what i have now, main.tscn, which gets loaded by a "intro blurb" scene. working in the editor, i use main.tscn and f6 play current scene, but the main game loads off "intro blurb" scene so the website/playables always run from that
	- or something similar, but i want to maintain that the web version starts at the player-facing start, and there's an easy way for me to quickly test a feature -- and i like the main.tscn entire scene structure, i think?
		- maybe some sort of 1-9 skip-to-content debug tools?

he is coming like - checkpoint minibosses every few days, instead of just pass/fail at end?


combatantdata base scene probably doesn't need to exist, can just do combatant.new() since it's a basic node? i guess future proof because i may want other components on it like a save/load



not sure on final boss uncertainty. i think i want the fights long, but then you can probably do the math in your head before it's over. phases (eg enrage at 50 and 20)? random chances (crit and flurry and regain armor)? obscure exact values (until researched ala magic tower, otherwise just a big hp bar)?


new enemy feature:
- no going back, so if you rush it you soft lock your game
	- maybe a tab menu here? choose the tab for the enemy you want?
		- this makes me think of some sort of roster of heroes and enemies, and you drag from the roster to the battlefield and connect them. so with one hero and two enemies you can just move em to the enemy you want, and with multiple heroes you can slap them wherever you want them
			- and can organize it however you want? enemies included
	- or just magic archery style they don't really fight back/soft lock, so it's a straight upgrade? just less efficient if you're not prepared than if you were?
		- can just have them not reset when they kill you? but then an enemy who attacks before you do still soft locks, or has mega armor or whatever
- no preview or anything for informed decision making
	- game design question here of course
	- but a populated tooltip/preview of their combat page would be cool?
- doesn't switch immediately which feels weird
	- maybe check if combat_ongoing then swap?
		- there's no combat_ongoing, currently the combat button decides whether you're able to start a new combat or not, and the combat manager just handles what the button says
		- i should probably have some sort of immutable-but-referenceable global state of "is combat going", for things like this. surely i'll have other things i don't want to interrupt combat for?


would be neat to have a super strong enemy that you can unlock before you can beat, and beating it "wins" the game (later of course it's just an unlock, but some sort of obstacle to work towards/to strategize against)
- frost armor (stuns for 1s when hit), retaliation (hits back when hit); anti speed
- only fun if you have options/loadouts, not just sunk costs from leveling up


having the xp gain be a pick-from-three instead of a menu seems like a good call

 
`if bonus_stat == Stats.Names.ATTACK_SPEED_MULTIPLIER: text_to_send += "%"`
having to manually add the percentage sign to certain attributes will be forgotten somewhere, i'd like it to be programmatic
- would be nice if that stats themselves have some sort of descriptor or flag? get_stat_display_name?
- maybe just a global helper function? not sure the generalized use case, but maybe once i have a second use case i can find the common thread
- now that i think about it, it will probably also get lost in code since it's just an int like anything else, just needs to be scaled to a factor of 100 (eg attack:int = 5, attack_speed:int = 50, is required... i wonder if some sort of class that inherits from int would be useful?)


currently using hardcoded exponential factor manually set in 3 unlocks, would like Balance_Data equivalent
- probably in BalanceData have an enum with basic frameworks (exponential gradual 1.5, linear cost=initial_cost, exponential insane 2.5, etc) - and pick from those with resource, or custom
- maybe just labels like BalanceData, reference an enum like current Supplies and Tags, and just add/edit those


the popup ui thing isn't constrained to screen size, i know it's temporary but i really do need it to be (eg. type a really long description and it all clips out)


expand this tag system
- expose on ui somehow
- figure out what i want to do with it more specifically?


random ui elements have hardcoded editor tooltips, would love to pull that from a database somewhere for easy perusal/editing
- just needs a unique custom script for every object with a tooltip
	- not sure how to handle this with packed scenes duplicated
		- i guess i can always have a tooltip enum choice, and the packed scene has an @export tooltip_preset
		- with optional "custom" which spits out a warning and a link to the node, but works


basicevents.supply_add and economy.add_supply sorta do the same thing but it's fucked. clean up which should be called where. some things connect to supply_add which can be bypassed by economy.add_supply
- probably keep economy and delete basicevents, and have economy send out an update signal which things can subscribe to