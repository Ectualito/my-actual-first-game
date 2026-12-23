extends Area2D

@onready var animation_player: AnimationPlayer = $AnimationPlayer


func _on_body_entered(player: Node2D) -> void:
	print("+1 coin")
	$CollisionShape2D.queue_free()
