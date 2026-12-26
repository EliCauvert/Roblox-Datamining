-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local Parent = script:FindFirstAncestor("Moments").Parent
local FoundationModule = require(Parent.Foundation)
local LocalizationModule = require(Parent.Localization)
local ReactModule = require(Parent.React)
local UseLocalizationFunction = LocalizationModule.Hooks.useLocalization
local ButtonVariant = FoundationModule.Enums.ButtonVariant
local InputSize = FoundationModule.Enums.InputSize
local ProgressShape = FoundationModule.Enums.ProgressShape
local ProgressSize = FoundationModule.Enums.ProgressSize
local Config = { retry = "Feature.Moments.Action.RetryLoadingComments" }

return function(Frame: Frame)
	-- upvalues: UseLocalizationFunction (copy), Config (copy), ReactModule (copy), FoundationModule (copy), ProgressShape (copy), ProgressSize (copy), InputSize (copy), ButtonVariant (copy)
	local UseLocalizationResult = UseLocalizationFunction(Config)
	
	if Frame.status == "Loading" then
		return ReactModule.createElement(FoundationModule.View, {
			tag = "col align-x-center size-full-0 auto-y padding-y-medium",
			testId = "moments-comments-load-more-loading",
			LayoutOrder = Frame.LayoutOrder
		}, {
			Spinner = ReactModule.createElement(FoundationModule.Progress, {
				testId = "moments-comments-load-more-spinner",
				shape = ProgressShape.Circle,
				size = ProgressSize.Medium
			})
		})
	elseif Frame.status == "Failed" then
		return ReactModule.createElement(FoundationModule.Button, {
			testId = "moments-comments-load-more-retry",
			LayoutOrder = Frame.LayoutOrder,
			text = UseLocalizationResult.retry,
			onActivated = Frame.onRetry,
			size = InputSize.Small,
			variant = ButtonVariant.Standard
		})
	else
		return nil
	end
end