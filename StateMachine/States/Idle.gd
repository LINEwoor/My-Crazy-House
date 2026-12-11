class_name IdleState
extends State

@export var idle_duration: float = 0.0
@export var next_state_name: StringName = &""

var _timer: float = 0.0

func enter(_prev: State) -> void:
	_timer = 0.0
	enemy.velocity = Vector3.ZERO
	enemy.play_anim("idle")

func physics_update(delta: float) -> void:
	enemy.velocity.x = 0.0
	enemy.velocity.z = 0.0
	enemy.move_and_slide()

	if enemy.vision.can_see_player():
		var chase := enemy.get_node_or_null("States/Chase")
		if chase:
			state_machine.change_to(chase)
		return

	if idle_duration > 0.0 and next_state_name != &"":
		_timer += delta
		if _timer >= idle_duration:
			var next := enemy.get_node_or_null("States/" + next_state_name)
			if next:
				state_machine.change_to(next)