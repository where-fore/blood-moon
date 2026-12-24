
boss battle

- doesn't look cool yet
	- ~~probably make some ui_combatant_large with bigger icons or something~~
	- some decoration or animation for the blank screen would be cool, stars twinkling or rain falling or whatever
		- probably polish creep but it would be a fun touch
- doesn't flow in game yet
	- ~~currently "5" debug key~~
		- ~~disable that~~
		- ~~tie to a time limit? a button on ui for now?~~
			- ~~"challenge progenitor" button somewhere? costs 10 skulls?~~
	- dying doesn't lead to skill tree afterwards, just a debug "died for real" message
	- winning doesn't lead to a win game screen
	- skill tree doesn't do anything or lead back into restarted game
		- game doesn't restart


boss -> text full screen -> hourglass skill tree scene, click, 


text full screen, slot in the scrolling text
- have it be a component with @export variables for the top part, including an @export:RichTextLabel for the label to control. prepacked scene i can just add under any label 
- have the current message thing have a more permanent place, probably a uiboxminimal at the bottom of the screen that pops up with the text, no scrolling?

swap all random node2d's to just nodes, to describe that they don't exist in space



unlocking enemies should probably be an order, nastier->legendary->progenitor, not just kinda randomly becoming available? but i do like the idea of knowing what you're working towards... at least i should code a system to support chained unlocks because i will probably want that at some point
- maybe the unlock has an @export for "next-in-chain" which takes an unlock, and it sends that up to the menu when it gets unlocked?
	- but then in further links i can't see where its origin is...
- could do a convoluted signal chain, which is fine enough but kinda feels like hardcoding for nothing. i guess the above @export is as well. maybe unlock_chains autoload which tracks this progress, and individual unlocks listen for unlockChain.chain_progressed(StringName, int), and match stringName and int to their chain and step?
	- enums again baby


enemy ui hp resets before death animation plays

the boss ui combatant is death animating like the regular enemy one, and if you swap during it you can see the death animation
- can have a transition delay or whatever but this thing should not be animating





get the new visuals in
- some sort of isometric map, with large/highlighted areas to click and do stuff (cave for combat, place for training?)
- combat screen with choices of enemies
	- not sure here. tabs with different previews? grid with small previews (just icons? and attack?) and clicking them takes you to them?
	- probably write out all i have to see here then go from there
- ~~skill tree menu~~
- time passing, probably a moon (phases? more blood like?)
	- ramping weather effects would be cool but polish
- a big enemy would be cool, full screen size not just a lil icon



get some premise-writing in
- check out "he is coming" opening blurb
- tldr apocalypse soon, found a time amulet, used it to try again
	- for editor work: probably have a "main game scene" which is what i have now, main.tscn, which gets loaded by a "intro blurb" scene. working in the editor, i use main.tscn and f6 play current scene, but the main game loads off "intro blurb" scene so the website/playables always run from that
	- or something similar, but i want to maintain that the web version starts at the player-facing start, and there's an easy way for me to quickly test a feature -- and i like the main.tscn entire scene structure, i think?
		- maybe some sort of 1-9 skip-to-content debug tools?

he is coming like - checkpoint minibosses every few days, instead of just pass/fail at end?






not sure on final boss uncertainty. i think i want the fights long, but then you can probably do the math in your head before it's over. phases? random chance? obscure exact values (until researched ala magic tower)?




combat manger combatant_base_scene really should be a combatantData resource that's hardcoded, and a combat_base_scene that is a blank slate to apply data to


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