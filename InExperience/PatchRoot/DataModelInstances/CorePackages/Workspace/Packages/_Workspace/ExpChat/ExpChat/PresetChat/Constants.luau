-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

return {
	AccessLevel = { Enabled = "Enabled" },
	LayoutMode = { Tray = "Tray", FlyOut = "FlyOut" },
	Analytics = {
		EventTypes = { Click = "click", Show = "show", Dismiss = "dismiss" },
		ClickActions = { Open = "open", Close = "close" },
		Components = {
			PresetTray = "preset_tray",
			PresetTooltip = "preset_ftux",
			PresetKeyboardIcon = "preset_keyboard_icon",
			PresetEntryPointButton = "preset_entry_point_button",
			AutocompleteDropdown = "autocomplete_dropdown",
			EmojiDropdown = "emoji_dropdown",
			MainInputBar = "exp_chat_main_input_bar",
			PresetAutocomplete = "preset_autocomplete"
		},
		ExtendedStandardizedFields = {
			Enum.TelemetryStandardizedField.AddOsInfo,
			Enum.TelemetryStandardizedField.AddSessionInfo,
			Enum.TelemetryStandardizedField.AddUniverseId,
			Enum.TelemetryStandardizedField.AddPlaceId,
			Enum.TelemetryStandardizedField.AddPlaceInstanceId,
			Enum.TelemetryStandardizedField.AddPlaySessionId
		}
	}
}