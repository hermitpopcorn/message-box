class_name NameplatesHelper

static var map: Dictionary[String, MessageBox.NameplateSettings] = {
	"Yoshiko": MessageBox.NameplateSettings.new("Yoshiko", 0.0, 0.0),
	"Dia": MessageBox.NameplateSettings.new("Dia", 0.46, 1.0),

	"Amane": MessageBox.NameplateSettings.new("Amane", 0.927, 0.9874, 0.868),
	"Miu": MessageBox.NameplateSettings.new("Miu", 0.454, 0.878, 1.055),
	"Amane-Miu": MessageBox.NameplateSettings.new("Miu", 0.927, 0.9874, 0.868),
}

static func get_by_name(name: String) -> MessageBox.NameplateSettings:
	if map.has(name):
		return map[name].duplicate()

	return MessageBox.NameplateSettings.new(name)
