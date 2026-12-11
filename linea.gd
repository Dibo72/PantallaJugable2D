extends Node2D

@onready var linea: Line2D = $Linea
@onready var centro: Node2D = $CentroRueda
@onready var pie: RigidBody2D = $Pie

func _ready() -> void:
	linea.width = 6.0
	linea.default_color = Color.DARK_RED
	linea.points = [centro.position, pie.position]

func _physics_process(_delta: float) -> void:
	linea.points = [centro.position, pie.position]
