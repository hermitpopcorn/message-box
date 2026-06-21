class_name MessageBox
extends Control

@export var message_speed: int = 30 # In miliseconds
@export var play_advance_click_sound = true

# Child nodes
@onready var background: TextureRect = $TextBox
@onready var message: RichTextLabel = $TextBox/MessageText
@onready var nameplate: TextureRect = $TextBox/NamePlate
@onready var nameplate_text: RichTextLabel = $TextBox/NamePlate/NameText
@onready var next_caret: Control = $TextBox/CaretArrow
@onready var click_sound_player: AudioStreamPlayer = $ClickSound
@onready var message_tick_timer: Timer = $MessageTickTimer
@onready var wait_timer: Timer = $WaitTimer

enum {DISABLED, STANDBY, TYPING, WAITING_INPUT}
enum {PICKUP, NO_CONFIRMATION}

# Private variables
var message_length: int
var typing_finsihed: bool = true
var tweening_finished: bool = true
var state = DISABLED
var tags: Array[int] = []
var instructions: Dictionary = {}
var temporary_message_speed: int = 0
var active_tween: Tween

signal finished_typing
signal finished_tweening
signal clicked
signal next
signal hovered
signal blurred

class NameplateSettings:
	var set_show: bool
	var speaker_name: String
	var hue: float
	var saturation: float
	var brightness: float
	func _init(param_name: String, param_hue: float = 0.0, param_saturation: float = 1.0, param_brightness: float = 1.0):
		self.speaker_name = param_name
		self.hue = param_hue
		self.saturation = param_saturation
		self.brightness = param_brightness
		self.set_show = true if self.speaker_name.length() > 0 else false
	func duplicate() -> NameplateSettings:
		return NameplateSettings.new(self.speaker_name, self.hue, self.saturation, self.brightness)

class ParsedTags:
	var text: String
	var tags: Array[int]
	func _init(param_text: String, param_tags: Array[int]):
		self.text = param_text
		self.tags = param_tags

func _ready() -> void:
	self.message.text = ""
	self.visible = true if (self.modulate.a == 1) else false
	self.state = STANDBY

func _parse_tags_from_text(text: String) -> ParsedTags:
	var scanned_tags: Array[int] = []
	var tag_scan = true
	while (tag_scan):
		# Continue text (text begins with "_") or fresh text?
		if (text.begins_with("_")):
			text = text.substr(1)
			scanned_tags.push_back(PICKUP)
		# Skip without player confirmation (text ends with ">>")?
		elif (text.ends_with(">>")):
			text = text.substr(0, text.length() - 2)
			scanned_tags.push_back(NO_CONFIRMATION)
		else:
			tag_scan = false
	return ParsedTags.new(text, scanned_tags)

func _parse_instructions_from_text(text: String, push_by: int = 0) -> Array:
	# Instructions are packaged in this format:
	# { character_id: instruction[] }
	# Character_id being the position of when the instruction takes place
	var scanned_instructions: Dictionary[int, Array] = {}
	var instruction_scan = true
	while (instruction_scan):
		var opening_bracket_position = text.find("{")
		if (opening_bracket_position != -1):
			# Count all preceeding bbcodes
			var scan_index = 0
			var bbcodes = [];
			while (scan_index <= opening_bracket_position):
				var s_pos = text.find("[", scan_index)
				if (s_pos == -1 || s_pos > opening_bracket_position):
					break
				else:
					var e_pos = text.find("]", scan_index + 1)
					if (e_pos == -1):
						break
					else:
						bbcodes.push_back([s_pos, e_pos])
						scan_index = e_pos

			var closing_bracket_position = text.find("}")
			if (closing_bracket_position != -1):
				var instruction = text.substr(opening_bracket_position, closing_bracket_position - opening_bracket_position + 1)
				var instruction_index = opening_bracket_position;
				for i in bbcodes:
					instruction_index -= ((i[1] - i[0]) + 1)
				if (!scanned_instructions.has(push_by + instruction_index)):
					scanned_instructions[push_by + instruction_index] = []
				scanned_instructions[push_by + instruction_index].append(instruction.substr(1, instruction.length() - 2))
				text = text.substr(0, opening_bracket_position) + text.substr(closing_bracket_position + 1, -1)
			else:
				instruction_scan = false
		else:
			instruction_scan = false
	return [text, scanned_instructions]

func show_text(text: String, nameplate_settings: NameplateSettings) -> void:
	self.state = TYPING
	var parse = []

	# Check for message tags
	parse = self._parse_tags_from_text(text)
	text = parse.text
	self.tags = parse.tags

	# If tagged PICKUP, advance by previous message's length
	var push_by = 0
	if (PICKUP in self.tags):
		push_by = (self.get_bbcodeless_text(self.message.text)).length()

	# Check for message instructions
	parse = self._parse_instructions_from_text(text, push_by)
	text = parse[0]
	self.instructions = parse[1]

	if (PICKUP in self.tags):
		self.message.visible_characters = (self.get_bbcodeless_text(self.message.text)).length()
		self.message.text = self.message.text + text
	else:
		self.message.visible_characters = 0
		self.message.text = text
	self.message_length = (self.get_bbcodeless_text(self.message.text)).length()
	self.typing_finsihed = false
	self.next_caret.visible = false
	if (nameplate_settings.set_show):
		self._show_nameplate(nameplate_settings.speaker_name, nameplate_settings.hue, nameplate_settings.saturation, nameplate_settings.brightness)
	else:
		self._hide_nameplate()

	self._go_over_instructions()
	if (self.temporary_message_speed > 0):
		self.message_tick_timer.start((float(self.temporary_message_speed) / 1000))
		self.temporary_message_speed = 0
	else:
		self.message_tick_timer.start(float(self.message_speed) / 1000)

func get_bbcodeless_text(text: String) -> String:
	var loop = true
	while (loop):
		var s_pos = text.find("[")
		if (s_pos == -1):
			loop = false
		else:
			var e_pos = text.find("]")
			text = text.substr(0, s_pos) + text.substr(e_pos + 1)
	return text

func _go_over_instructions() -> void:
	var continue_on = true
	# If the current character position matches any of the instructions
	if (self.message.visible_characters in self.instructions):
		# Loop over the instructions if more than one
		for instruction in self.instructions[self.message.visible_characters]:
			# Wait
			if (instruction.begins_with("w")):
				self.message_tick_timer.stop()
				self.wait_timer.start(instruction.substr(1).to_float())
				continue_on = false # Do not continue to _end_type_text_character
			# Change speed
			elif (instruction.begins_with("s")):
				var speed = instruction.substr(1)
				# Reset if unspecified
				if (speed == ""): speed = self.message_speed
				else: speed = speed.to_int()

				# If already started typing text, set timer wait time. else, set temp message speed
				if (self.message.visible_characters > 0):
					self.message_tick_timer.wait_time = float(speed) / 1000
				else:
					self.temporary_message_speed = speed
	if continue_on:
		self._end_type_text_character()

func _start_type_text_character() -> void:
	self.message.visible_characters += 1
	self._go_over_instructions()

func _end_type_text_character() -> void:
	if (self.message.visible_characters >= self.message_length):
		self._end_typing()

func _intext_timer_timeout() -> void:
	self._end_type_text_character()
	self.message_tick_timer.start() # Restart normal tick timer

func _show_nameplate(speaker_name: String, hue: float = 0.0, saturation: float = 1.0, brightness: float = 1.0) -> void:
	if (self.nameplate.visible == false || self.nameplate.modulate.a < 0.1):
		self.nameplate.modulate.a = 0
		var tween = get_tree().create_tween()
		tween.tween_property(self.nameplate, "modulate:a", 1, 0.2)
		self.nameplate.visible = true
	self.nameplate_text.bbcode_text = speaker_name
	self.nameplate.material.set_shader_parameter("shift_amount", hue)
	self.nameplate.material.set_shader_parameter("saturation_amount", saturation)
	self.nameplate.material.set_shader_parameter("brightness_amount", brightness)

func _hide_nameplate() -> void:
	if (self.nameplate.visible == true || self.nameplate.modulate.a > 0.9):
		var tween = get_tree().create_tween()
		tween.tween_property(self.nameplate, "modulate:a", 0, 0.2)
		tween.tween_callback(func(): self.nameplate.visible = false)
	else:
		self.nameplate.visible = false

func _skip_typing() -> void:
	self.message_tick_timer.stop()
	self.message.visible_characters = self.message.text.length()
	self._end_typing()

# Function to finish up after all characters have been shown on the message box
func _end_typing() -> void:
	self.message_tick_timer.stop()
	for i in self.message_tick_timer.get_children():
		self.message_tick_timer.remove_child(i)
	self.typing_finsihed = true
	self.state = WAITING_INPUT
	if !(NO_CONFIRMATION in self.tags):
		self.next_caret.visible = true
	emit_signal("finished_typing", self.tags)

func animate_hide(animate: bool = true) -> void:
	self.toggle_visibility(false, animate)

func animate_show(animate: bool = true) -> void:
	self.toggle_visibility(true, animate)

func toggle_visibility(target_visibility: bool, animate: bool = true) -> void:
	self._hide_nameplate()
	self.next_caret.visible = false
	if target_visibility == true:
		self.modulate.a = 0;
		self.visible = true
	else:
		self.message.text = ""
	if (animate):
		var tween = _create_tween()
		tween.tween_property(self, "modulate:a", (1 if target_visibility else 0), 0.5)
	else:
		self.modulate.a = (1 if target_visibility else 0)
		self.tweening_finished = true
		if self.modulate.a == 1:
			self.state = STANDBY
		else:
			self.state = DISABLED
		if self.modulate.a == 0: self.visible = false
		self._end_tween()

func _create_tween() -> Tween:
	var tween = get_tree().create_tween()
	tween.finished.connect(self._on_tween_finished)
	self.tweening_finished = false
	self.active_tween = tween

	return tween

func _skip_tween() -> void:
	_end_tween()

func _end_tween() -> void:
	if (self.active_tween):
		self.active_tween.custom_step(999)
		self.active_tween = null
	else:
		_on_tween_finished()

func _on_tween_finished() -> void:
	self.tweening_finished = true
	if self.modulate.a == 1:
		self.state = STANDBY
	else:
		self.state = DISABLED
	if self.modulate.a == 0: self.visible = false
	emit_signal("finished_tweening")

func _advance() -> void:
	if self.typing_finsihed && self.tweening_finished:
		self.next_caret.visible = false
		self._play_click_sfx()
		emit_signal("next")
		self.state = STANDBY
	else:
		if !self.typing_finsihed:
			self._skip_typing()
		if !self.tweening_finished:
			self._skip_tween()

func _play_click_sfx() -> void:
	if (!self.play_advance_click_sound): return
	if (self.state != WAITING_INPUT): return
	self.click_sound_player.play()

func _on_click(event) -> void:
	if (event is InputEventMouseButton):
		if (event.button_index == MOUSE_BUTTON_LEFT and event.pressed):
			emit_signal("clicked")
			self._advance()

func _input(event) -> void:
	if event.is_action_pressed("ui_accept"):
		emit_signal("clicked")
		self._advance()

func _on_hover() -> void: emit_signal("hovered")
func _on_blur() -> void: emit_signal("blurred")
