
# big problems
- sometimes text just fades away way too fast. seems to be related to other text fading, and signals getting crossed? haven't been able to recreate intentionally but has happened multiple times. for example, changing time_scale (sends a notification to the toast window at the bottom, which fades) while the death text scroll happens - the death text scroll fades away like one line in, very bad.
	- hmmm it happened when i wasn't having any other text on screen, was testing a space-bar skip and the space bar input wasn't even connected to anything....

# smaller problems


-  ui stretch with overfilled containers
	if you just add containers, and then overfill them, it stretches the entire game ui.

	also as a similar example, the large reward screen doesn't stretch itself, even though i thought it would. i intended the whole window to stretch...![[Pasted image 20261118110600.png]]
	- it should probably have a maximum size set, and when a label hits that maximum size it word wraps
- when filling the rewards dictionary for enemies, apparently i can just edit the supply itself and completely change that resource game-wide? somehow i messed with a name and then xp was skulls gamewide and it was ass to debug? make it read only somehow?
- placeholder