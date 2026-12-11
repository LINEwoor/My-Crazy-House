class_name PatrolState
extends State

@export var waypoints: Array[Vector3] = []
@export var walk_animation : String
var index := 0

func enter(_prev: State) -> void:
	enemy.play_anim(walk_animation)
	_go_next()

func physics_update(_d: float) -> void:
	enemy.move_to(waypoints[index], enemy.move_speed)
	if enemy.global_position.distance_to(waypoints[index]) < 1.0:
		index = (index + 1) % waypoints.size()
		_go_next()
	if enemy.vision.can_see_player():
		state_machine.change_to(enemy.get_node("States/Chase"))

func _go_next() -> void:
	if waypoints.size() > 0:
		enemy.navigation_agent.target_position = waypoints[index]