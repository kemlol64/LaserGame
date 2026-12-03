extends Area2D
class_name Objet

@export var nom: String
@export var type: String
@export var icon: Texture2D
@export var description: String

func _ready() -> void:
	body_entered.connect(_on_body_entered)
	if icon and has_node("Sprite2D"):
		$Sprite2D.texture = icon

func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		body.item_touched.emit(self)   # le joueur lit les attributs de cet objet
		queue_free()
