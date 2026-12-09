
extends Node2D

func _ready():
    var left = $CanvasLayer/Controls/Left
    var right = $CanvasLayer/Controls/Right
    var jump = $CanvasLayer/Controls/Jump

    left.button_down.connect(func():
        Input.action_press("ui_left")
    )
    left.button_up.connect(func():
        Input.action_release("ui_left")
    )

    right.button_down.connect(func():
        Input.action_press("ui_right")
    )
    right.button_up.connect(func():
        Input.action_release("ui_right")
    )

    jump.button_down.connect(func():
        Input.action_press("ui_accept")
    )
    jump.button_up.connect(func():
        Input.action_release("ui_accept")
    )
