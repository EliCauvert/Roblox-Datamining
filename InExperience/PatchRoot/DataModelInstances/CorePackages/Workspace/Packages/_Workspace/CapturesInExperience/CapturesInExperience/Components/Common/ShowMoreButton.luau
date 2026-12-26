-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local Parent = script.Parent.Parent.Parent
local Parent1 = Parent.Parent
local LocalizationModule = require(Parent1.Localization)
local ReactModule = require(Parent1.React)
local UseLocalizationFunction = LocalizationModule.Hooks.useLocalization
local EventNamesModule = require(Parent.Analytics.EventNames)
local MenuButtonModule = require(Parent.Components.Common.MenuButton)
local UseAnalyticsModule = require(Parent.Analytics.useAnalytics)

return function(Frame)
	-- upvalues: UseAnalyticsModule (copy), UseLocalizationFunction (copy), ReactModule (copy), EventNamesModule (copy), MenuButtonModule (copy)
	local UseAnalyticsModuleResult = UseAnalyticsModule()
	
	return ReactModule.createElement(MenuButtonModule, {
		buttonHeight = Frame.buttonHeight,
		LayoutOrder = Frame.LayoutOrder,
		onActivated = ReactModule.useCallback(function()
			-- upvalues: UseAnalyticsModuleResult (copy), EventNamesModule (upval), Frame (copy)
			UseAnalyticsModuleResult.fireEvent(EventNamesModule.CapturesShowMoreInGameMenu)
			Frame.onActivated()
		end, { Frame.onActivated }),
		text = UseLocalizationFunction({ showMore = "Feature.Avatar.Action.ShowMore" }).showMore
	})
end