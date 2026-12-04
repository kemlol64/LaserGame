extends Area2D
class_name Bullet

@export var speed: float = 600.0
var direction: Vector2 = Vector2.RIGHT
var damage: float = 5.0

func _ready() -> void:
	body_entered.connect(_on_body_entered)
	await get_tree().create_timer(3.0).timeout
	queue_free()

func _physics_process(delta: float) -> void:
	position += direction * speed * delta

func _on_body_entered(body: Node2D) -> void:
	if not body.is_in_group("player"):
		queue_free()
