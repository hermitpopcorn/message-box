extends Node2D

func event1() -> Array:
	return [
		1.0,
		['>sprite|show|bg', {
			'src': preload('res://scenes/bg/izumito.png'),
			'position': Vector2(0, 0),
		} ],
		0.5,
		['>show_message_box'],
		['>audio|sfx|bike', {
			'src': preload('res://scenes/audio/bike_00.wav'),
		} ],
		1.0,
		['>sprite|show|yoshiko', {
			'src': preload('res://scenes/dialog-sprites/yoshiko_n2.png'),
			'position': Vector2(-265, 540),
			'duration': 0.1,
			'z_index': 2,
		} ],
		['>sprite|move|yoshiko', {
			'position': Vector2(1201, 540),
			'duration': 0.5,
		} ],
		['>sprite|move|yoshiko|nowait', {
			'position': Vector2(1250, 540),
			'duration': 10,
		} ],
		['>audio|voice', { 'src': preload('res://scenes/audio/yoshiko_00.wav') }],
		"Yoshiko|Yo.",
		['>sprite|change|yoshiko', {
			'src': preload('res://scenes/dialog-sprites/yoshiko_a2.png'),
		} ],
		['>audio|voice', { 'src': preload('res://scenes/audio/yoshiko_01.wav') }],
		"Yoshiko|Let's get this party goin', YOROSHIKU!!",
		['>sprite|dim|yoshiko'],
		['>sprite|show|dia', {
			'src': preload('res://scenes/dialog-sprites/dia_a2.png'),
			'position': Vector2(2211, 540),
			'duration': 0.1,
			'z_index': 1,
		} ],
		['>sprite|move|dia', {
			'position': Vector2(510, 540),
			'duration': 0.5,
		} ],
		['>sprite|move|dia|nowait', {
			'position': Vector2(480, 540),
			'duration': 10,
		} ],
		['>audio|voice', { 'src': preload('res://scenes/audio/dia_00.wav') }],
		"Dia#0.39|YOROSHIKU.",
		['>sprite|light|yoshiko|nowait'],
		['>sprite|dim|dia'],
		['>sprite|clear|yoshiko'],
		['>sprite|clear|dia'],
		['>container|move|sprites|nowait', {
			'scale': Vector2(1.1, 1.1),
			'rotation': 5,
			'position': Vector2(-50+960, 50+540),
			'duration': 0.5,
		} ],
		['>container|move|background|nowait', {
			'scale': Vector2(1.3, 1.3),
			'rotation': 10,
			'duration': 0.5,
		} ],
		['>sprite|move|yoshiko', {
			'scale': Vector2(1.2, 1.2),
			'duration': 0.5,
		} ],
		['>container|move|background|nowait', {
			'position': Vector2(30+960, 0+540),
			'duration': 10,
		} ],
		['>sprite|move|yoshiko|nowait', {
			'position': Vector2(1280, 540),
			'duration': 10,
		} ],
		['>audio|voice', { 'src': preload('res://scenes/audio/yoshiko_02.wav') }],
		"Yoshiko|Wuzzat? Your decoration game WEAK. You dare callin' this christmas decor, huh?!",
		['>container|clear|background'],
		['>sprite|clear|yoshiko'],
		['>sprite|dim|yoshiko|nowait'],
		['>sprite|light|dia|nowait'],
		['>container|move|sprites|nowait', {
			'scale': Vector2(1.1, 1.1),
			'rotation': -5,
			'position': Vector2(50+960, 50+540),
			'duration': 0.5,
		} ],
		['>container|move|background|nowait', {
			'scale': Vector2(1.3, 1.3),
			'rotation': -10,
			'duration': 0.5,
		} ],
		['>sprite|move|yoshiko|nowait', {
			'scale': Vector2(1.0, 1.0),
			'duration': 0.5,
		} ],
		['>sprite|move|dia', {
			'scale': Vector2(1.2, 1.2),
			'position': Vector2(480, 650),
			'duration': 0.5,
		} ],
		['>container|move|background|nowait', {
			'position': Vector2(-30+960, 0+540),
			'duration': 10,
		} ],
		['>sprite|move|dia|nowait', {
			'position': Vector2(510, 650),
			'duration': 10,
		} ],
		['>audio|voice', { 'src': preload('res://scenes/audio/dia_01.wav') }],
		"Dia#0.39|What, you got a problem with one of my creations?!",
		['>container|clear|background'],
		['>sprite|clear|yoshiko'],
		['>sprite|clear|dia'],
		['>sprite|light|yoshiko|nowait'],
		['>sprite|dim|dia'],
		['>container|move|sprites|nowait', {
			'scale': Vector2(1.1, 1.1),
			'rotation': 5,
			'position': Vector2(-50+960, 50+540),
			'duration': 0.5,
		} ],
		['>container|move|background|nowait', {
			'scale': Vector2(1.3, 1.3),
			'rotation': 10,
			'duration': 0.5,
		} ],
		['>sprite|move|yoshiko', {
			'scale': Vector2(1.2, 1.2),
			'duration': 0.5,
		} ],
		['>container|move|background|nowait', {
			'position': Vector2(0+960, 0+540),
			'duration': 10,
		} ],
		['>sprite|move|dia|nowait', {
			'position': Vector2(550, 650),
			'duration': 10,
		} ],
		['>sprite|move|yoshiko|nowait', {
			'position': Vector2(1200, 540),
			'duration': 10,
		} ],
		['>audio|voice', { 'src': preload('res://scenes/audio/yoshiko_03.wav') }],
		"Yoshiko|I got problems with ALL your creations!",
		['>container|clear|background'],
		['>container|clear|sprites'],
		['>container|move|background|nowait', {
			'position': Vector2(0+960, 50+540),
			'scale': Vector2(1.4, 1.4),
			'duration': 0.5,
		} ],
		['>container|move|sprites|nowait', {
			'position': Vector2(-100+960, 215+540),
			'scale': Vector2(1.3, 1.3),
			'duration': 0.5,
		} ],
		['>sprite|move|yoshiko|nowait', {
			'scale': Vector2(1.5, 1.5),
			'duration': 0.5,
		} ],
		['>audio|voice', { 'src': preload('res://scenes/audio/yoshiko_04.wav') }],
		"Yoshiko|Don't be disrespectin' Christmas, skank!",
		['>sprite|hide|bg'],
		['>sprite|hide|yoshiko|nowait', {
			'duration': 0.5,
		} ],
		['>sprite|hide|dia|nowait', {
			'duration': 0.5,
		} ],
		['>hide_message_box'],
		1.0,
		['>sprite|remove|yoshiko'],
		['>sprite|remove|dia'],
		['>container|reset|background'],
		['>container|reset|sprites'],
	]

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$EventProcessor.set_sequence(event1())
	$EventProcessor.start()

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
