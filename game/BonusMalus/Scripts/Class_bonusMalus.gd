extends Objet
class_name BonusMalus

@export var health_change: float = 0.0
@export var speed_change: float = 0.0
@export var score: int = 0   # AJOUT : points ajoutés au score du joueur (négatif pour en retirer)

func appliquer_effet(player: Node) -> void:
	print("--- AVANT --- vie: ", player.health, " | vitesse: ", player.speed, " | score: ", player.score)
	player.health += health_change
	player.speed += speed_change
	player.health = clampf(player.health, 0, 100)
	player.speed = clampf(player.speed, 100, 600)
	player.score += score
	print("--- APRÈS --- vie: ", player.health, " | vitesse: ", player.speed, " | score: ", player.score)
	if player.health <= 0:
		print("Le joueur est mort")
		player.died.emit()
