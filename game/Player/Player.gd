extends CharacterBody2D

signal item_touched(objet: Objet)
signal died

@export var speed : float = 300
@export var health: float = 100

# Attributs de la munition
var damage: float = 5.0
var cadence: float = 0.5
var ammo: int = 10

func _ready() -> void:
	add_to_group("player")
	item_touched.connect(_on_item_touched)

func _on_item_touched(objet: Objet) -> void:
	if objet is Bullet:
		damage = objet.Damage       
		cadence = objet.Cadence
		ammo += objet.chargeur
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
	velocity = speed * direction
	move_and_slide()
