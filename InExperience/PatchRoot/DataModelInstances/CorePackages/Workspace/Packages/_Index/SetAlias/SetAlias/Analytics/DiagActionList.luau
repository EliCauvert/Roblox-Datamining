-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local EventNamesModule = require(script.Parent.Enums.EventNames)

return {
	[EventNamesModule.CustomizeNameModalOpened] = {
		name = game:DefineFastString("CustomizeNameModalOpened", "CustomizeNameModalOpened")
	},
	[EventNamesModule.CustomizeNameClearedInput] = {
		name = game:DefineFastString("CustomizeNameClearedInput", "CustomizeNameClearedInput")
	},
	[EventNamesModule.CustomizeNameMaximumCharLimitTyped] = {
		name = game:DefineFastString("CustomizeNameMaximumCharLimitTyped", "CustomizeNameMaximumCharLimitTyped")
	},
	[EventNamesModule.CustomizeNameModalClosed] = {
		name = game:DefineFastString("CustomizeNameModalClosed", "CustomizeNameModalClosed")
	},
	[EventNamesModule.CustomizeNameSaved] = {
		name = game:DefineFastString("CustomizeNameSaved", "CustomizeNameSaved")
	},
	[EventNamesModule.CustomizeNameSaveAttemptInvalidInput] = {
		name = game:DefineFastString("CustomizeNameSaveAttemptInvalidInput", "CustomizeNameSaveAttemptInvalidInput")
	}
}