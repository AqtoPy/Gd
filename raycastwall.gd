# Добавьте RayCast3D на персонажа
@onready var wall_checker = $WallChecker

func is_near_wall():
    return wall_checker.is_colliding()

func _physics_process(delta):
    if is_near_wall() and Input.is_action_just_pressed("attach_to_wall"):
        # Получаем нормаль стены через RayCast
        var wall_normal = wall_checker.get_collision_normal()
        attach_to_wall(wall_normal)
