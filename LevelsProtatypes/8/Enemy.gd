class_name Enemy
extends CharacterBody3D

signal state_changed(old_state, new_state)
signal player_spotted(player)
signal player_lost

@export var move_speed: float = 3.0
@export var chase_speed: float = 6.0
@export var vision_range: float = 15.0
@export var hearing_range: float = 10.0

@export var navigation_agent: NavigationAgent3D
@export var animation_player: AnimationPlayer
#@export var vision: VisionComponent
#@export var hearing: HearingComponent
@export var state_machine: StateMachine

var player: Node3D

func _ready() -> void:
	state_machine.setup(self)
	player = get_tree().get_first_node_in_group("player")

func _physics_process(delta: float) -> void:
	state_machine.update(delta)

func move_to(target: Vector3, speed: float) -> void:
	navigation_agent.target_position = target
	var next := navigation_agent.get_next_path_position()
	velocity = (next - global_position).normalized() * speed
	move_and_slide()

func play_anim(name: StringName) -> void:
	if animation_player.has_animation(name):
		animation_player.play(name)