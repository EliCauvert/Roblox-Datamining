-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local EventNamesModule = require(script.Parent.Enums.EventNames)

return {
	[EventNamesModule.EditProfileBackgroundOpened] = {
		name = game:DefineFastString("EditProfileBackgroundOpened", "EditProfileBackgroundOpened")
	},
	[EventNamesModule.EditProfileBackgroundLoadingStage] = {
		name = game:DefineFastString("EditProfileBackgroundLoadingStage", "EditProfileBackgroundLoadingStage")
	},
	[EventNamesModule.BackgroundSelected] = {
		name = game:DefineFastString("BackgroundSelected", "BackgroundSelected")
	},
	[EventNamesModule.EditProfileBackgroundFailure] = {
		name = game:DefineFastString("EditProfileBackgroundFailure", "EditProfileBackgroundFailure")
	}
}