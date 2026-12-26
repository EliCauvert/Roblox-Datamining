-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local EventNamesModule = require(script.Parent.Enums.EventNames)

return {
	[EventNamesModule.DiscoverabilityModalLoad] = {
		name = game:DefineFastString("DiscoverabilityModalLoadCounter", "DiscoverabilityModalLoad")
	},
	[EventNamesModule.DiscoverabilityModalContinue] = {
		name = game:DefineFastString("DiscoverabilityModalContinueCounter", "DiscoverabilityModalContinue")
	},
	[EventNamesModule.DiscoverabilityModalClose] = {
		name = game:DefineFastString("DiscoverabilityModalCloseCounter", "DiscoverabilityModalClose")
	},
	[EventNamesModule.DiscoverabilityModalRadioButtonClick] = {
		name = game:DefineFastString("DiscoverabilityModalRadioButtonClickCounter", "DiscoverabilityModalRadioButtonClick")
	}
}