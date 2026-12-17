local FFlagLazyHelpReactViewModule = require(script.Flags.FFlagLazyHelpReactView)

return {
	HelpReactView = if FFlagLazyHelpReactViewModule then nil else require(script.HelpReactView),
	getHelpReactView = function()
		return require(script.HelpReactView)
	end,
	Constants = require(script.Constants),
	Flags = {
		FFlagRefactorHelpPage = require(script.Flags.FFlagRefactorHelpPage),
		FFlagHelpPageMountVR = require(script.Flags.FFlagHelpPageMountVR),
		FFlagHelpPageIXPExposure = require(script.Flags.FFlagHelpPageIXPExposure),
		FFlagHelpPageCCL = require(script.Flags.FFlagHelpPageCCL),
		FFlagHelpPageGamepadScroll = require(script.Flags.FFlagHelpPageGamepadScroll),
		FStringHelpPageIXPLayer = require(script.Flags.FStringHelpPageIXPLayer),
		FFlagLazyHelpReactView = FFlagLazyHelpReactViewModule
	},
	["jest.config"] = script["jest.config"]
}