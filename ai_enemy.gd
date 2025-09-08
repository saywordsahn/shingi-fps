extends CharacterBody3D

var dmg = 15
var hdmg = 20
@onready var animation_player: AnimationPlayer = $Skeleton_Mage/AnimationPlayer
@onready var collision_shape_3d: CollisionShape3D = $CollisionShape3D
@onready var head_collision: CollisionShape3D = $HeadCollision

@export var health = 150
const SPEED = 5.0
const JUMP_VELOCITY = 4.5
var is_alive: bool = true

func take_damage(amount: float) -> void:
	if not is_alive: return
	if is_in_group('damageable'):
		health -= 15
	if health <= 0:
		print('dead')
		animation_player.play('Death_A')
		is_alive = false
		set_physics_process(false)
		collision_shape_3d.queue_free()
		head_collision.queue_free()


func head_take_damage(amount: float) -> void:
	if not is_alive: return
	if is_in_group('damageable'):
		health -= 20
	if health <= 0:
		print('dead')
		animation_player.play('Death_A')
		is_alive = false
		set_physics_process(false)
		collision_shape_3d.queue_free()
		head_collision.queue_free()


func _ready() -> void:
	animation_player.play('Unarmed_Idle')
	
	
func _physics_process(delta: float) -> void:
	if not is_on_floor():
		velocity += get_gravity() * delta

	# Handle jump.
	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		velocity.y = JUMP_VELOCITY

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var input_dir := Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
	var direction := (transform.basis * Vector3(input_dir.x, 0, input_dir.y)).normalized()
	if direction:
		animation_player.play('Walking_B')
		velocity.x = direction.x * SPEED
		velocity.z = direction.z * SPEED
	else:
		animation_player.play('Unarmed_Idle')
		velocity.x = move_toward(velocity.x, 0, SPEED)
		velocity.z = move_toward(velocity.z, 0, SPEED)

	move_and_slide()
