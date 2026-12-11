class_name StateMachine
extends Node

@export var initial_state: State

var current: State
var enemy: Enemy

func setup(owner_enemy: Enemy) -> void:
	enemy = owner_enemy
	for child in get_children():
		if child is State:
			child.enemy = enemy
			child.state_machine = self

	current = initial_state
	current.enter(null)

func change_to(next: State) -> void:
	if next == null or next == current:
		return
	current.exit()
	var prev := current
	current = next
	current.enter(prev)

func physics_update(delta: float) -> void:
	current.physics_update(delta)