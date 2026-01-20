extends CharacterBody2D


const SPEED = 300.0
const JUMP_VELOCITY = -400.0


func _enter_tree() -> void:
	#set_multiplayer_authority(multiplayer.get_unique_id())
	set_multiplayer_authority(name.to_int())

func _ready() -> void:
	if !is_multiplayer_authority():
		return
	
func _process(_delta: float) -> void:
	play_walk_animation()
	

func play_idle_animation():
	%AnimationPlayer.play("idle")


func play_walk_animation():
	%AnimationPlayer.play("walk")

#func _physics_process(_delta: float) -> void:
	##if !is_multiplayer_authority():
		##return
	#var direction := Input.get_vector("move_left", "move_right","move_up", "move_down")
	#if direction:
		#velocity = direction * SPEED
	#else :
		#velocity = Vector2.ZERO
	#move_and_slide()

func _physics_process(_delta: float) -> void:
	if not is_multiplayer_authority():
		return
		
	var direction := Input.get_vector("move_left", "move_right","move_up", "move_down")
	if direction:
		velocity = direction * SPEED
	else:
		velocity = Vector2.ZERO

	move_and_slide()



func _on_area_reunion_body_entered(body: Node2D) -> void:
	if body is CharacterBody2D:
		print("hola david")
		OS.shell_open("https://meet.google.com/pih-kxgn-knq")
