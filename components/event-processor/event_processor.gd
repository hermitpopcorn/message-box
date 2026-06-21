extends Node

# Child nodes
@onready var message_box: Node = $MessageBoxUILayer/MessageBox
@onready var display_container: Node = $EventDisplayLayer/DisplayContainer
@onready var background_container: Node = $EventDisplayLayer/DisplayContainer/BackgroundContainer
@onready var sprites_container: Node = $EventDisplayLayer/DisplayContainer/SpriteContainer
@onready var audio_container: Node = $AudioContainer
@onready var bgm_player: AudioStreamPlayer = $AudioContainer/BGMPlayer
@onready var wait_timer: Timer = $WaitTimer
@onready var debug_sequence_index_display: Node = $EventDisplayLayer/SequenceIndexDisplay

var tweens_container: Array[Tween] = []
var camera
var sequence: Array[Variant]
var current_index: int = -1
var running: bool = false
var active: bool = false
var nextable: bool = true

var sprites: Dictionary = {}
var audio: Dictionary = {}
var sprite_tweens: Dictionary = {}

var wait_queue: Array[Tween] = []

signal sequence_finished
signal sequence_paused
signal hovered
signal blurred

func _ready() -> void:
	self.message_box.hide()

	# Debugging tool
	debug_sequence_index_display.visible = OS.is_debug_build()

func set_camera(new_camera) -> void:
	self.camera = new_camera

func set_sequence(new_sequence: Array) -> void:
	self.sequence = new_sequence

func make_tween(node: Node) -> Tween:
	var tween: Tween = get_tree().create_tween()
	tween.finished.connect(self._on_sprite_tween_completed.bind(tween, node))
	self.tweens_container.append(tween)

	# Register to container variable
	if !(self.sprite_tweens.has(node)):
		self.sprite_tweens[node] = [];
	self.sprite_tweens[node].append(tween)

	return tween

func start() -> void:
	if OS.is_debug_build(): print("[EVPR] sequence started")

	self.reset()
	self.resume()

func resume() -> void:
	self.running = true
	self.active = true

	self._advance_sequence()

func pause() -> void:
	self.running = false
	if OS.is_debug_build(): print("[EVPR] sequence paused")
	emit_signal("sequence_paused")

func reset() -> void:
	self.running = false
	self.current_index = -1
	if OS.is_debug_build(): debug_sequence_index_display.set_text(String.num(self.current_index))
	self.active = false

func _advance_sequence() -> void:
	# Clear wait
	self.wait_timer.stop()
	# Set nextable to true
	self.nextable = true

	# Advance index
	self.current_index += 1
	if OS.is_debug_build(): debug_sequence_index_display.set_text(String.num(self.current_index))

	# If there are still more to process
	if (self.current_index < self.sequence.size()):
		self._execute_sequence(self.current_index)
	# If end of sequence
	else:
		self.running = false
		self.active = false
		if OS.is_debug_build(): print("[EVPR] sequence finished")
		emit_signal("sequence_finished")

func _execute_sequence(index: int) -> void:
	if OS.is_debug_build(): print("[EVPR] executing sequence index " + str(index))
	var entry = self.sequence[index]

	# Array will be converetd to dictionary and be processed in the following if block
	if (entry is Array):
		entry = self._translate_shortcode(entry)

	# Process dictionary
	if (entry is Dictionary):
		match entry.command:
			"hide_message_box":
				self.message_box.animate_hide()
			"show_message_box":
				self.message_box.animate_show()
			"sprite":
				self.show_sprite(entry.options)
			"container":
				self.show_container(entry.options)
			"audio":
				self.play_audio(entry.options)
			"pause_sequence":
				self.pause()
			"queue_free_sprites":
				for i in self.sprites:
					i.free()
				self.sprites.clear()
			"sequence":
				self.manipulate_sequence(entry.options)
			_:
				push_error("invalid event command")
				self._advance_sequence()
	# Process string as message box text
	elif (entry is String):
		self.show_text(entry)
	# Process float as wait
	elif (entry is float):
		self.wait(entry)
	# Process callable as... callable. And call it
	elif (entry is Callable):
		entry.call()
		if OS.is_debug_build(): print("[EVPR] next by callable finish")
		self._advance_sequence()

func manipulate_sequence(options: Dictionary) -> void:
	match options.action:
		"wait":
			self.wait(options.key.to_float(), options.wait || false)
		_:
			push_error("invalid sequence event action")
			self._advance_sequence()

func wait(length: float, force_waiting: bool = false) -> void:
	if force_waiting:
		self.nextable = false
	self.wait_timer.wait_time = length
	self.wait_timer.start()

# Text command string is has the following format:
# name#hue|message_text
func show_text(text: String) -> void:
	var message: String
	var speaker_name: String
	var custom_hue: float = -1.0; # negative 1 for unset
	var custom_saturation: float = -1.0; # negative 1 for unset
	var nameplate_settings: MessageBox.NameplateSettings
	
	var separator_position: int = text.find("|")
	if (separator_position == -1):
		speaker_name = ""
		message = text
	else:
		var split_text: PackedStringArray = text.split("|")
		speaker_name = split_text[0]
		message = split_text[1]
		
		# Use text after # in name as custom hue rotation
		var hue_separator_position: int = split_text[0].find("#")
		if (hue_separator_position >= 0):
			var hue_split_text: PackedStringArray = split_text[0].split("#")
			speaker_name = hue_split_text[0]
			var hue_parameter_text: String = hue_split_text[1]
			# Use text after _ (after #) in name as custom saturation
			var saturation_separator_position: int = hue_parameter_text.find("_")
			if (saturation_separator_position >= 0):
				var saturation_split_text: PackedStringArray = hue_parameter_text.split("_")
				var saturation_parameter_text: String = saturation_split_text[1]
				if saturation_parameter_text.length() > 0:
					custom_saturation = saturation_parameter_text.to_float()
				hue_parameter_text = saturation_split_text[0]
			if hue_parameter_text.length() > 0:
				custom_hue = hue_parameter_text.to_float()
		
	# Get nameplate settings by name
	nameplate_settings = NameplatesHelper.get_by_name(speaker_name)
	if (custom_hue >= 0.0):
		nameplate_settings.hue = custom_hue
	if (custom_saturation >= 0.0):
		nameplate_settings.saturation = custom_saturation

	self.message_box.show_text(message, nameplate_settings)

func play_audio(options: Dictionary) -> void:
	if (options.action == "bgm"):
		var play = true
		# Stop current BGM if different
		if (self.bgm_player.is_playing()):
			if (self.audio["bgm"] != options.src):
				self.bgm_player.stop()
			else:
				# Do nothing
				play = false
		if (play):
			self.bgm_player.stream = options.src if options.src is Resource else load(options.src)
			self.audio["bgm"] = options.src
			self.bgm_player.play()
			if OS.is_debug_build(): print("[EVPR] next by audio play (bgm)")
	elif (options.action == "voice" || options.action == "sfx"):
		# Assign from options if given, or set default
		var key = options.action
		if (options.has("key")): key = options.key
		# Remove existing audio (with same key) beforehand
		if (self.audio.has(key)):
			self.audio[key].queue_free()
			self.audio_container.remove_child(self.audio[key])
			self.audio.erase(key)
		# Create new AudioStreamPlayer
		var new_audio = AudioStreamPlayer.new()
		new_audio.stream = options.src if options.src is Resource else load(options.src)
		match (options.action):
			"voice": new_audio.bus = "Voice"
			"sfx": new_audio.bus = "SFX"
		self.audio[key] = new_audio
		self.audio_container.add_child(new_audio)
		new_audio.finished.connect(self._on_audio_finish.bind(options.action, key))
		new_audio.play()
		if OS.is_debug_build(): print("[EVPR] next by audio play (" + options.action + ")")
	else:
		push_warning("invalid audio action: " + options.action)
	self._advance_sequence()

func _on_audio_finish(type: String, key: String) -> void:
	if (type == "voice" || type == "sfx"):
		self.audio[key].queue_free()
		self.audio_container.remove_child(self.audio[key])
		self.audio.erase(key)

func show_container(options: Dictionary):
	var target
	match (options.key):
		"sprites":
			target = self.sprites_container
		"background", "bg":
			target = self.background_container

	self._manipulate_sprite(target, options)

func show_sprite(options: Dictionary) -> void:
	var sprite: Node

	# If new (by create or take) sprite
	if (options.action == "show" || options.action == "take"):
		# Remove existing one beforehand
		if (self.sprites.has(options.key)):
			if (options.key.substr(0, 2) == "bg"):
				self.background_container.remove_child(self.sprites[options.key])
			else:
				self.sprites_container.remove_child(self.sprites[options.key])
			self.sprites[options.key].queue_free()
			self.sprites.erase(options.key)
		# Create new sprite
		if (options.action == "show"):
			sprite = TextureRect.new()
			sprite.texture = options.src if options.src is Resource else load(options.src)
			sprite.mouse_filter = Control.MOUSE_FILTER_IGNORE
			if (options.key.substr(0, 2) == "bg"):
				sprite.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_COVERED
				# Sprite.expand = false
				sprite.size = Vector2(int(ProjectSettings.get_setting("display/window/size/viewport_width")), int(ProjectSettings.get_setting("display/window/size/viewport_height")))
			else:
				sprite.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
				# Sprite.expand = true
				sprite.custom_minimum_size.x = sprite.texture.get_width()
				sprite.custom_minimum_size.y = min(sprite.texture.get_height(), int(ProjectSettings.get_setting("display/window/size/viewport_height")))
				sprite.pivot_offset.x = sprite.custom_minimum_size.x / 2
				sprite.pivot_offset.y = sprite.custom_minimum_size.y / 2
			if (options.has("scale")):
				sprite.rect_scale = options.scale
			else:
				sprite.scale = Vector2(1, 1)
			#if (options.has("z_index")):
				#sprite.z_index = options.z_index
			if (options.has("position")):
				sprite.position = self._calculate_position(sprite, options.position)
			sprite.modulate.a = 0 # Start invisible
		# Take existing sprite
		elif (options.action == "take"):
			sprite = options.node
			sprite.modulate.a = 0
			sprite.visible = true
			(sprite.get_parent()).remove_child(sprite)

		# Add to container
		if (options.key.substr(0, 2) == "bg"):
			# Add to bg container
			self.background_container.add_child(sprite)
		else:
			# Add to sprite contianer
			self.sprites_container.add_child(sprite)
		# Register sprite to collection
		self.sprites[options.key] = sprite
	# If manipulating existing sprite
	else:
		sprite = self.sprites[options.key]

	self._manipulate_sprite(sprite, options)

func _calculate_position(sprite: Node, new_position: Vector2) -> Vector2:
	# Only applies to control nodes
	if (!(sprite is Control)): return new_position
	var pivot_offset = sprite.get_pivot_offset()
	return Vector2(new_position.x - pivot_offset.x, new_position.y - pivot_offset.y)

func _manipulate_sprite(target: Node, options: Dictionary) -> void:
	var duration = 1; if options.has("duration"): duration = options.duration
	var delay = 0; if options.has("delay"): delay = options.delay
	var wait_for_animation = true
	if (options.has("wait")):
		wait_for_animation = options.wait

	match options.action:
		"show", "hide":
			# Interpolate visibility
			var tween = self.make_tween(target)
			tween.tween_property(target, "modulate:a", 1 if options.action == "show" else 0, duration).set_delay(delay)
			if (wait_for_animation): self.wait_queue.push_back(tween)
		"change":
			if (!(target is TextureRect) && !(target is Sprite2D)): push_error("'Change' event called on invalid type")
			target.texture = options.src if options.src is Resource else load(options.src)
		"move":
			# Move according to options
			var tween: Tween = self.make_tween(target)
			if (options.has("scale")):
				tween.parallel().tween_property(target, "scale", options.scale, duration).set_delay(delay)
			if (options.has("rotation")):
				tween.parallel().tween_property(target, "rotation", deg_to_rad(options.rotation), duration).set_delay(delay)
			if (options.has("position")):
				tween.parallel().tween_property(target, "position", self._calculate_position(target, options.position), duration).set_delay(delay)
			if (options.has("opacity")):
				tween.parallel().tween_property(target, "modulate:a", options.opacity, duration).set_delay(delay)
			if (wait_for_animation): self.wait_queue.push_back(tween)
			# Tween.start()
		"dim", "light":
			var color = Color("#7c7c7c")
			if (options.action == "light"): color = Color("#ffffff")
			if (!options.has("duration")): duration = 0.2 # Minimum duration
			# Keep opacity
			var alpha = target.modulate.a
			color.a = alpha
			var tween = self.make_tween(target)
			tween.tween_property(target, "modulate", color, duration).set_delay(delay)
			if (wait_for_animation): self.wait_queue.push_back(tween)
			# Tween.start()
		"stop":
			for tween in self.sprite_tweens[target]: tween.pause()
		"resume":
			for tween in self.sprite_tweens[target]: tween.play()
		"finish":
			for tween in self.sprite_tweens[target]: tween.custom_step(999)
		"clear":
			for tween in self.sprite_tweens[target]: tween.kill()
			self.sprite_tweens[target].clear()
		"reset":
			target.scale = Vector2(1, 1)
			target.rotation = 0
			target.position = Vector2(0, 0)
		"remove":
			for tween in self.sprite_tweens[target]: tween.custom_step(999)
			self.sprite_tweens[target].clear()
			target.queue_free()
			if sprites.has(options.key): sprites.erase(options.key)

	# Immediately advance if queue is empty
	if (self.wait_queue.size() == 0):
		if OS.is_debug_build(): print("[EVPR] next by zero wait queue show sprite/container")
		self._advance_sequence()

# Translate shortcodes
# ...which are commands packed in an array with the format:
# [">command string", options_dictionary]
# Command string MUST begin with > as to not confuse it with regular dialogue text
func _translate_shortcode(shortcode: Array) -> Dictionary:
	var command: String = shortcode[0]
	var options: Dictionary
	var translated: Dictionary

	if (!command.begins_with(">")): push_error("Shortcode string didn't start with '>'.")

	# Take second item as options
	if (shortcode.size() >= 2):
		options = shortcode[1]

	# Split command string by |
	var split_command: Array = command.split("|")
	# Set main command (first item after split)
	translated = { "command": split_command[0].trim_prefix(">") }

	# Options (action & key)
	if (split_command.size() > 1):
		options.action = split_command[1] # Take second item as action
		translated.options = options
		if (split_command.size() >= 3):
			translated.options.key = split_command[2] # Take third item as key

	# Additional options (such as skip waiting for animation)
	if (split_command.size() >= 4):
		if (translated.command != "voice"):
			if (split_command[3] == "nowait"):
				translated.options.wait = false
			elif (split_command[3] == "wait"):
				translated.options.wait = true

	return translated

func _on_next(_sender = null) -> void:
	if (self.running && self.nextable):
		# Cancel if queue is not empty
		if (self.wait_queue.size() > 0): return

		if OS.is_debug_build(): print("[EVPR] next by next")
		self._advance_sequence()

func _on_MessageBox_finished_typing(tags: Array[String] = []) -> void:
	if ("NO_CONFIRMATION" in tags):
		self._advance_sequence()

func _on_MessageBox_finished_tweening() -> void:
	if (self.wait_queue.size() == 0 && self.running):
		if OS.is_debug_build(): print("[EVPR] next by mbox finished tweening")
		self._advance_sequence()

func _on_sprite_tween_completed(tween: Tween, node: Node) -> void:
	# Remove from tween registry
	self.sprite_tweens[node].erase(tween)

	if (self.wait_queue.has(tween)):
		self.wait_queue.erase(tween)
		if (self.wait_queue.size() == 0 && self.running):
			if OS.is_debug_build(): print("[EVPR] next by sprite tween completed")
			self._advance_sequence()

func _on_WaitTimer_timeout() -> void:
	if OS.is_debug_build(): print("[EVPR] next by wait timeout")
	self._advance_sequence()

func _on_hover(emitter: String) -> void: emit_signal("hovered", emitter)
func _on_blur(emitter: String) -> void: emit_signal("blurred", emitter)
