extends Area2D
class_name Objet

@export var nom: String
@export_enum("bullet", "bonus", "malus") var type: String
@export var icon: Texture2D
@export var description: String

@export_group("Si type = bullet")
@export var bullet_scene: PackedScene
@export var Damage: float = 5.0
@export var Cadence: float = 0.5
@export var chargeur: int = 10

func _ready() -> void:
	body_entered.connect(_on_body_entered)
	if icon and has_node("Sprite2D"):
		$Sprite2D.texture = icon

func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		if type == "bullet":
			body.item_touched.emit(self)  
		else:
			appliquer_effet(body)    
		queue_free()

func appliquer_effet(player: Node) -> void: 
	pass
