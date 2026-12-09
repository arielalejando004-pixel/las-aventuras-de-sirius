
extends CharacterBody2D

const SPEED = 300.0
const JUMP_VELOCITY = -450.0
const GRAVITY = 1000.0

func _physics_process(delta):
    if not is_on_floor():
        velocity.y += GRAVITY * delta

    var direction = Input.get_axis("ui_left", "ui_right")

    velocity.x = direction * SPEED

    if Input.is_action_just_pressed("ui_accept") and is_on_floor():
        velocity.y = JUMP_VELOCITY

    move_and_slide()

func _draw():
    # Cuerpo negro
    draw_circle(Vector2(0, 0), 25, Color.BLACK)

    # Orejas
    draw_colored_polygon(PackedVector2Array([
        Vector2(-20, -15),
        Vector2(-25, -45),
        Vector2(-5, -25)
    ]), Color.BLACK)

    draw_colored_polygon(PackedVector2Array([
        Vector2(20, -15),
        Vector2(25, -45),
        Vector2(5, -25)
    ]), Color.BLACK)

    # Ojos celestes
    draw_circle(Vector2(-9, -5), 4, Color.CYAN)
    draw_circle(Vector2(9, -5), 4, Color.CYAN)
