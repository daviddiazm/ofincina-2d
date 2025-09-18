extends Node2D

func _process(delta: float) -> void:
	play_walk_animation()


func play_idle_animation():
	%AnimationPlayer.play("idle")


func play_walk_animation():
	%AnimationPlayer.play("walk")
