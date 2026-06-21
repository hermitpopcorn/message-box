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

func pasta() -> Array:
	return [
		1.0,
		['>audio|bgm', {
			'src': preload('res://scenes/audio/pasta/fuyu.ogg'),
		}],
		['>show_message_box'],
		0.5,
		['>audio|voice', { 'src': preload('res://scenes/audio/pasta/pasta-01.ogg') }],
		"Amane|{s45}It's so fun eating together with everyone.",
		['>audio|voice', { 'src': preload('res://scenes/audio/pasta/pasta-02.ogg') }],
		"Miu|Right?",
		['>audio|voice', { 'src': preload('res://scenes/audio/pasta/pasta-03.ogg') }],
		
		
		
		['>hide_message_box'],
		2.0,
		['>sprite|show|bg', {
			'src': preload('res://scenes/bg/pasta/saizeriya.jpg'),
			'position': Vector2(0, 0),
		} ],
		0.5,
		# Show characters
		['>sprite|show|kosuzu|nowait', {
			'src': preload('res://scenes/dialog-sprites/pasta/kachimachi.png'),
			'position': Vector2(-365, 640),
			'duration': 0.1,
			'z_index': 1,
		} ],
		['>sprite|show|ginko|nowait', {
			'src': preload('res://scenes/dialog-sprites/pasta/momose.png'),
			'position': Vector2(-365, 590),
			'duration': 0.1,
			'z_index': 1,
		} ],
		['>sprite|show|hime|nowait', {
			'src': preload('res://scenes/dialog-sprites/pasta/anyouji.png'),
			'position': Vector2(-365, 540),
			'duration': 0.1,
			'z_index': 1,
		} ],
		['>sprite|show|izumi|nowait', {
			'src': preload('res://scenes/dialog-sprites/pasta/katsuragi.png'),
			'position': Vector2(-365, 540),
			'duration': 0.1,
			'z_index': 1,
		} ],
		['>sprite|show|ceras|nowait', {
			'src': preload('res://scenes/dialog-sprites/pasta/yanagida.png'),
			'position': Vector2(-365, 640),
			'duration': 0.1,
			'z_index': 1,
		} ],
		# Move in
		['>sprite|move|hime|nowait', {
			'position': Vector2(1301, 540),
			'duration': 0.5,
		} ],
		['>sprite|move|kosuzu|nowait', {
			'position': Vector2(501, 640),
			'duration': 0.5,
		} ],
		['>sprite|move|izumi|nowait', {
			'position': Vector2(1501, 540),
			'duration': 0.5,
		} ],
		['>sprite|move|ginko|nowait', {
			'position': Vector2(801, 590),
			'duration': 0.5,
		} ],
		['>sprite|move|ceras|nowait', {
			'position': Vector2(1, 640),
			'duration': 0.5,
		} ],
		0.5,
		# Slide
		['>sprite|move|izumi|nowait', {
			'position': Vector2(1550, 540),
			'duration': 5,
		} ],
		['>sprite|move|hime|nowait', {
			'position': Vector2(1350, 540),
			'duration': 5,
		} ],
		['>sprite|move|ginko|nowait', {
			'position': Vector2(850, 590),
			'duration': 5,
		} ],
		['>sprite|move|kosuzu|nowait', {
			'position': Vector2(550, 640),
			'duration': 5,
		} ],
		['>sprite|move|ceras|nowait', {
			'position': Vector2(50, 640),
			'duration': 5,
		} ],
		['>audio|voice', { 'src': preload('res://scenes/audio/pasta/pasta-04.ogg') }],
		['>show_message_box'],
		"Amane|Yesterday,{w0.5}{s50} we went out to eat with everyone.",
		['>audio|voice', { 'src': preload('res://scenes/audio/pasta/pasta-05.ogg') }],
		"Amane|{s90}We ate spaghetti,{w0.6} but...",
		# Zoom to Ceras
		['>sprite|dim|izumi|nowait'],
		['>sprite|dim|ginko|nowait'],
		['>sprite|dim|kosuzu|nowait'],
		['>sprite|dim|hime|nowait'],
		# Show spaghetti
		['>sprite|show|spaghet|nowait', {
			'src': preload('res://scenes/dialog-sprites/pasta/food_spaghetti_carbonara.png'),
			'position': Vector2(50, 1240),
			'duration': 0.1,
			'z_index': 2,
		} ],
		['>sprite|move|spaghet|nowait', {
			'position': Vector2(50, 690),
			'duration': 1,
		} ],
		# Actually zoom into Ceras
		['>container|move|sprites|nowait', {
			'scale': Vector2(1.6, 1.6),
			'rotation': 5,
			'position': Vector2(1200+960, 200+540),
			'duration': 0.5,
		} ],
		['>container|move|background', {
			'scale': Vector2(1.3, 1.3),
			'rotation': 10,
			'duration': 0.5,
		} ],
		['>container|move|sprites|nowait', {
			'position': Vector2(1250+960, 200+540),
			'duration': 10,
		} ],
		['>audio|voice', { 'src': preload('res://scenes/audio/pasta/pasta-06.ogg') }],
		"Amane|{s45}Mii-chan{w1} just can't seem to finish her plate.",
		# Zoom out from Ceras, into 4
		['>sprite|light|izumi|nowait'],
		['>sprite|light|ginko|nowait'],
		['>sprite|light|kosuzu|nowait'],
		['>sprite|light|hime|nowait'],
		['>sprite|dim|ceras|nowait'],
		['>sprite|dim|spaghet|nowait'],
		['>container|stop|sprites'],
		['>container|move|sprites|nowait', {
			'scale': Vector2(1.2, 1.2),
			'rotation': 5,
			'position': Vector2(-95+960, 140+540),
			'duration': 0.5,
		} ],
		['>container|move|background', {
			'scale': Vector2(1.5, 1.5),
			'position': Vector2(100+960, 300),
			'rotation': 10,
			'duration': 0.5,
		} ],
		['>container|move|sprites|nowait', {
			'scale': Vector2(1.3, 1.3),
			'duration': 10,
		} ],
		['>audio|voice', { 'src': preload('res://scenes/audio/pasta/pasta-07.ogg') }],
		"Amane|We all said,{w0.7}{s60} \"It's okay, take your time.\"",
		1.0,
		['>container|move|sprites|nowait', {
			'scale': Vector2(1.5, 1.5),
			'position': Vector2(-195+960, 245+540),
			'duration': 10,
		} ],
		['>sprite|dim|bg'],
		['>audio|voice', { 'src': preload('res://scenes/audio/pasta/pasta-08.ogg') }],
		"Amane|But she actually took so long that we kinda got bored of waiting. And then Mii-chan said,",
		['>container|stop|sprites'],
		['>sprite|light|bg'],
		# Zoom back into Ceras
		['>sprite|dim|izumi|nowait'],
		['>sprite|dim|ginko|nowait'],
		['>sprite|dim|kosuzu|nowait'],
		['>sprite|dim|hime|nowait'],
		['>sprite|light|ceras|nowait'],
		['>sprite|light|spaghet|nowait'],
		['>container|move|sprites|nowait', {
			'scale': Vector2(1.6, 1.6),
			'rotation': 5,
			'position': Vector2(1200+960, 200+540),
			'duration': 0.5,
		} ],
		['>container|move|background', {
			'scale': Vector2(1.3, 1.3),
			'position': Vector2(200+960, -200+540),
			'rotation': 10,
			'duration': 0.5,
		} ],
		['>container|move|sprites|nowait', {
			'position': Vector2(1250+960, 200+540),
			'duration': 10,
		} ],
		['>audio|voice', { 'src': preload('res://scenes/audio/pasta/pasta-09.ogg') }],
		"Amane-Miu|\"I don't want this pasta to end!\"",
		# Show Emiyanagida
		['>sprite|show|static_emiyanagida|nowait', {
			'src': preload("res://scenes/dialog-sprites/pasta/emiyanagida.png"),
			'position': Vector2(0, 0),
			'duration': 1,
		} ],
		['>audio|voice', { 'src': preload('res://scenes/audio/pasta/pasta-10.ogg') }],
		"{s60}\"Pasta disappears if they are eaten...\"",
		0.5,
		# Hide Emiyanagida
		['>sprite|hide|static_emiyanagida', {
			'duration': 2,
		} ],
		['>audio|voice', { 'src': preload('res://scenes/audio/pasta/pasta-11.ogg') }],
		"Miu|I mean, pasta--{w0.7} I mean, spaghetti,{w1} is made with a fixed amount of strands, right?",
		# Show Emiyanagida again
		['>sprite|show|static_emiyanagida|nowait', {
			'src': preload("res://scenes/dialog-sprites/pasta/emiyanagida.png"),
			'position': Vector2(0, 0),
			'duration': 2,
		} ],
		['>audio|voice', { 'src': preload('res://scenes/audio/pasta/pasta-12.ogg') }],
		"So truly,{w1} {s70}noodles disappear if they are eaten...",
		# Hide Emiyanagida again
		['>sprite|stop|static_emiyanagida'],
		['>sprite|hide|static_emiyanagida', {
			'duration': 1,
		} ],
		# Audio with fettucine
		['>sprite|show|kachimachi_fettuccine|nowait', {
			'src': preload('res://scenes/dialog-sprites/pasta/fettuccine.png'),
			'position': Vector2(50, 0),
			'scale': Vector2(0.7, 0.7),
			'duration': 0.1,
			'z_index': 2,
		} ],
		['>sprite|move|kachimachi_fettuccine|nowait', {
			'position': Vector2(500, 600),
			'duration': 1,
		} ],
		['>audio|voice', { 'src': preload('res://scenes/audio/pasta/pasta-13.ogg') }],
		"Miu|{s60}You could choose to change it to...{w0.5} fettuccine?{w1} It was an option for the menu.{w0.8}{s30} And everyone else did that.",
		['>sprite|hide|kachimachi_fettuccine|nowait', {
			'duration': 0.5,
			'delay': 2.5,
		} ],
		['>audio|voice', { 'src': preload('res://scenes/audio/pasta/pasta-14.ogg') }],
		"Miu|But{w0.5}{s60} I chose not to do that,{s80} because...{w1}{s20} [b]the fettuccine version has less strands than the spaghetti.[/b]",
		# While zooming out
		['>container|move|sprites|nowait', {
			'scale': Vector2(1.4, 1.4),
			'position': Vector2(1100+960, 200+540),
			'delay': 0.3,
		} ],
		['>container|move|bg|nowait', {
			'scale': Vector2(1.2, 1.2),
			'delay': 0.3,
		} ],
		# In comes Izumi
		['>sprite|light|izumi|nowait'],
		['>sprite|move|izumi', {
			'position': Vector2(460, 640),
			'scale': Vector2(1.1, 1.1),
			'z_index': 3,
			'duration': 0.5,
		} ],
		['>audio|voice', { 'src': preload('res://scenes/audio/pasta/pasta-15.ogg') }],
		['>sprite|move|spaghet|nowait', {
			'scale': Vector2(1.2, 1.2),
			'duration': 1,
		} ],
		['>sprite|move|izumi|nowait', {
			'position': Vector2(400, 640),
			'duration': 2.5,
		} ],
		['>sprite|shake|izumi|nowait', {
			'strength': 50,
			'duration': 2,
		} ],
		"Amane|{w15}Then you should've just ordered a large serving!",
		1.0,
		['>hide_message_box'],
		['>fade2black'],
		1.0,
		['>sprite|remove|ceras'],
		['>sprite|remove|izumi'],
		['>container|reset|background'],
		['>container|reset|sprites'],
	]

func _ready() -> void:
	$EventProcessor.set_sequence(pasta())
	$EventProcessor.start()
