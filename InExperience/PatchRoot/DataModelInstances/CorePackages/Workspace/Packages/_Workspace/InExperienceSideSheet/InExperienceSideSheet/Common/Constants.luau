-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local ConstantsModule = require(script:FindFirstAncestor("InExperienceSideSheet").Parent.InExperienceSideSheetStore.Constants)

return {
	TweenDuration = 0.35,
	MenuScreenMargin = 20,
	NominalSideSheetWidth = 320,
	MinMenuWidthBesideSideSheet = 200,
	SideSheetDisplayOrder = ConstantsModule.SideSheetDisplayOrder,
	WindowBesideSideSheetDisplayOrder = ConstantsModule.WindowBesideSideSheetDisplayOrder,
	PurchasePromptDisplayOrder = ConstantsModule.PurchasePromptDisplayOrder,
	PurchasePromptTooltipDisplayOrder = ConstantsModule.PurchasePromptTooltipDisplayOrder,
	IntegrationIds = ConstantsModule.IntegrationIds,
	LocalizationKeys = {
		QuitButton = "Feature.SettingsHub.Label.QuitButton",
		QuitConfirmation = "Feature.SettingsHub.Label.QuitConfirmation",
		LogoutButton = "Feature.SettingsHub.Label.LogoutButton",
		LogoutConfirmation = "Feature.SettingsHub.Label.LogoutConfirmation",
		Resume = "InGame.HelpMenu.Resume"
	},
	SessionActionButtonNames = { SwitchServer = "SwitchServerButton" },
	SideSheetLoadBehavior = { Startup = 0, AfterGameLoaded = 1, FirstOpen = 2 }
}