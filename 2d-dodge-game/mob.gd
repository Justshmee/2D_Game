extends RigidBody2D


# Called when the node enters the scene tree for the first time.
func _ready():
	var mob_types = ["fly", "swim", "walk"]
	var chosen = mob_types.pick_random()
	$AnimatedSprite2D.animation = chosen
	$AnimatedSprite2D.play()

# Called every frame. 'delta' is the elapsed time since the previous frame.

func _on_visible_on_screen_notifier_2d_screen_exited():
	queue_free()
