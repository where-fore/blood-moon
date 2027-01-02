
# cool stuff
- attack animation / damage numbers
	- probably have an attack animation, and if a new attack fires during the animation (very fast game speed and/or fast attack speed), queue it and hasten the current animation, probably?
- combat rewards: have enemies give different rewards based on how you kill them?
	- killing a skeleton with slashing/piercing gives you literal bones you can work with, but bludgeoning gives you splinters which are worth more gold or something?
	- if you kill enemies while they are stunned, you get more rewards?
	- if you kill enemies above 50% hp you get more rewards (mix with a vampirism ability)?
	- a perk tree for rewards for combat, or maybe different rewards per enemy? both?
- combat interactivity: have daily consumables or other cooldown based buttons, which reward you for activating them at a certain time.
	- eg. 2 healing potions per day which restore to full, so you want to time them within the autocombat to heal the most.
	- or 2x attack speed potion, and your character has chances to enrage, so you want to stack those
# code / bugs
- combatants in content are saved as scenes, they should be resources. a combatantdata resource that the combatant reads some initialization data from, all the current @exports
- combatant buff setup is a bit finnicky - some values should be exposed and others should be underlined, it won't be obvious later what i should do when i want to buff a combatant

## enums
god what the hell is up with them
is my array indexing method good? it seems fucked, but so does creating dictionaries and matching them or whatever. it all seems bad and wrong? i should clarify exactly what i want (autocomplete name in editor for resources, for example) and search exactly how to do it?
## unlock scripting functionality:
- not sure how this gets defined. currently the unlockdata is a resource with @export functions. it sounds like i want these to be scripts like lieutenant? since unlocks will have to have custom scripts attached. or at least a custom script field, unlock_script - some unlocks will be basic stats, some with custom scripts? and unlock data calls certain functions on the script, if present?
	- can have unlockscript class which does stuff, and unlockdata has an @export array for that, and then if there's anything in the array it slaps through them?

## autosaving
generally my code isn't error-preventing, and it crashes frequently enough in edge cases i don't expect. obviously i'd like to get better at that, but in the meantime i should have a robust auto save system so it's not a problem to the end user
## export variable validation
having to create custom checks for every @export is so bad, i want a simple drag&drop where i get an error for something that has an @export that isn't defined on runtime

## rounding values
currently doing the int flooring built in, no mention of rounding anywhere. 50% more of 5 is 7, no two ways about it
would be nice if it was intentional, so i could decide globally how it rounds. maybe some sort of helper function for multiplication by a factor? it takes in an int, a float, multiplies them and rounds them safely and consistently, and returns a value. can just change that function to round up/down/stochastically
## global emit vs function
`BasicEvents.send_basic_message.emit("Time Scale set to: ", GlobalSettings.combat_time_scale)`
is probably not good formatting. i should have a send_basic_message() function, which calls the signal. having to access the signal properties correctly fails very easily (functions that expect parameters just break), so a function that can ask for arguments in tooltip is better for everyone
## a nice combatant - ui update pipeline
- have a "tracked by ui stat" class, which is basically just an int/float that has a getter/setter in it that sends the ui signal with the parent combatant. health = Stat.new(50, self) in combatant
	- this is cool, can also do this for things like export variables that auto fire errors
	- also works well for non-combatants, something like a weapon knows what stats it can draw from
- have a global list of stat stringnames, and then each combatant makes a dictionary of
	- each stat, and has their own function stats.get(name, 0), which returns the stat and signals the ui
	- make sure there's a boilerplate for a ui object that listens to these updates
# UI

- unlock menus should flash when a new unlock is available, until the tooltip for the new one pops up?
## assorted look polish
- the 9 patch should probably be drawn at like 20x20 not 16x16, cause they usually used with a 2px inner border
- the big choices should be their own part of a window probably, currently it's one window with three buttons, would rather three windows stacked
- currently the main game window simply clips content that would overlay it, it would be good if there's some way to make a maximum? so anything overflowing knows to shorten up?
	- i can set custom maximum sizes of course, but that doesn't solve positional problems. something half the size of the screen placed at 3/4 gets cut off by 1/4

## nice tooltip
https://docs.godotengine.org/en/stable/classes/class_control.html#class-control-private-method-make-custom-tooltip

seems like i have to override this on every control i want a custom tooltip for, if i want basic text

i actually may want to fully override though, and have every control with:
mouse_entered() -> void:
	tooltipmanager.show(global_position, my_tooltip_data_object)


so i can do a quick stylebox for tooltip, or i can do the full manager
seems like for a ui mockup i can validate the font size with just a stylebox? the actual border changing colours etc is nice but should function identically resolution-wise, so it comes later

## death animation / combat flow
- do something about the gamefeel of the death animations/new combat button? maybe the "start combat" button makes you select an enemy, instead of a greyed out button. more physical less interface friction
	- imagining a grid of enemies, can click to see stats, or click combat then on them to battle them specifically?

## scrolling text

scrolling text as a class + resource data instead of one script would be great, for the game-win scroll
- either make it a node with @export characteristics and parent_label, or make it a type of node that accepts a resource with the data set
- not sure how to add custom script listening if it's just @export characteristics
- but it feels like this should be a node-like component that i tack onto labels i want to have scroll functionality
- maybe just hook them into label's on_show or on_update? and the label itself determines how its text updates with a basic script? and the component just auto scrolls whenever it changes?
## combatant selection
- would be cool to preview stats
	- maybe long hold tooltip, initial mouse over just gives name, holding for ~2s gives full preview
	- can have that as a setting project-wide, either long hold or maybe shift/.modifier for more info
## placeholder