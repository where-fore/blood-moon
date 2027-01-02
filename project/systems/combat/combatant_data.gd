extends Resource
class_name CombatantData

@export_category("Base Logic")
@export var name:String
@export var portrait:Texture
@export var base_max_health:int
@export var base_max_health_multiplier:int = 100
@export var base_attack:int
@export var base_attack_multiplier:int = 100
@export var base_attack_speed:float
@export var base_attack_speed_multiplier:int = 100
@export var tags:Array[Tags.Names]
@export_category("Reward Logic")
@export var gives_basic_rewards:bool = true
@export var rewards:Dictionary[Supply, int]
@export_category("Scripted Reward Logic")
@export var gives_scripted_reward:bool = false
@export var reward_script:GDScript
