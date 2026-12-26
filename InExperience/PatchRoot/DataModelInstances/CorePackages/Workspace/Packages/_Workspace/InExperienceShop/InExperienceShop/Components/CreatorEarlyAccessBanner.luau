-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local Parent = script:FindFirstAncestor("InExperienceShop").Parent
local ReactModule = require(Parent.React)
local FoundationModule = require(Parent.Foundation)
local UseLocalizationFunction = require(Parent.Localization).Hooks.useLocalization
local FeedbackAlert = FoundationModule.FeedbackAlert
local AlertSeverity = FoundationModule.Enums.AlertSeverity
local Config = { message = "Feature.InExperienceShop.Label.PreviewBanner" }

return function(Frame)
	-- upvalues: UseLocalizationFunction (copy), Config (copy), ReactModule (copy), FeedbackAlert (copy), AlertSeverity (copy)
	return ReactModule.createElement(FeedbackAlert, {
		testId = "CreatorEarlyAccessBanner",
		severity = AlertSeverity.Info,
		title = UseLocalizationFunction(Config).message,
		LayoutOrder = Frame.LayoutOrder
	})
end