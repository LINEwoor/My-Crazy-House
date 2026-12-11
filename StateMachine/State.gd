class_name State
extends Node

var enemy: Enemy
var state_machine: StateMachine

func enter(_prev: State) -> void: pass
func exit() -> void: pass
func update(_delta: float) -> void: pass
func physics_update(_delta: float) -> void: pass