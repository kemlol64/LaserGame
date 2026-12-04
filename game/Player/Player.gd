extends CharacterBody2D

signal item_touched(objet: Objet)
signal died

@export var speed : float = 300
@export var health: float = 100
var score: int = 0
@export var bullet_scene: PackedScene  # MODIF : renommé (avant bullet_tir_scene), glisser bullet.tscn

@onready var pivot: Node2D = $Pivot 
@onready var bullet_spawn: Marker2D = $Pivot/BulletSpawn

# Attributs de la munition
var damage: float = 5.0
var cadence: float = 0.5
var ammo: int = 10

func _ready() -> void:
	add_to_group("player")
	item_touched.connect(_on_item_touched)

func _on_item_touched(objet: Objet) -> void:
	print("objet touché | type = '", objet.type, "' | bullet_scene = ", objet.bullet_scene)
	if objet.type == "bullet":
		var meme_balle: bool = bullet_scene != null and objet.bullet_scene != null and objet.bullet_scene.resource_path == bullet_scene.resource_path  # MODIF : bullet_scene
		if meme_balle:
			ammo += objet.chargeur
		else:
			bullet_scene = objet.bullet_scene  # MODIF : bullet_scene
			damage = objet.Damage
			cadence = objet.Cadence
			ammo = objet.chargeur
	elif objet is BonusMalus:
		health += objet.health_change 
		speed += objet.speed_change
		if health <= 0:
			died.emit()

func _process(delta: float) -> void:
	var direction = Vector2.ZERO

	if Input.is_action_pressed("left_walk"):
		direction.x = -1
	if Input.is_action_pressed("right_walk"):
		direction.x = 1
	if Input.is_action_pressed("up_walk"):
		direction.y = -1
	if Input.is_action_pressed("down_walk"):
		direction.y = 1

	if direction.x != 0 or direction.y != 0:
		direction = direction.normalized()

	if direction.x != 0: 
		pivot.scale.x = sign(direction.x) 
	velocity = speed * direction
	move_and_slide()

	if Input.is_action_just_pressed("Fire"):
		print("Fire détecté")
		shoot()

func shoot() -> void:
	if bullet_scene == null:
		return
	if ammo <= 0:
		return
	ammo -= 1 
	print("munitions : ", ammo)  
	var bullet: Bullet = bullet_scene.instantiate()
	bullet.global_position = bullet_spawn.global_position
	bullet.direction = Vector2(pivot.scale.x, 0)
	bullet.scale.x = pivot.scale.x
	bullet.damage = damage
	get_tree().current_scene.add_child(bullet)
