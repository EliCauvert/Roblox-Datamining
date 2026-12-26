-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.6ms ]]

local Parent = script:FindFirstAncestor("EditProfileBackground").Parent
local ReactModule = require(Parent.React)
local FoundationModule = require(Parent.Foundation)
local HeaderBar = require(Parent.UIBlox).App.Bar.HeaderBar
local MakeBackButtonFunction = require(Parent.AppHeaderBar).makeBackButton
local UseLocalizationFunction = require(Parent.Localization).Hooks.useLocalization
local UseLastInputModeFunction = require(Parent.FocusNavigationUtils).useLastInputMode
local View = FoundationModule.View

return function(p1)
	-- upvalues: UseLastInputModeFunction (copy), UseLocalizationFunction (copy), MakeBackButtonFunction (copy), ReactModule (copy), View (copy), HeaderBar (copy)
	local IsFocus = UseLastInputModeFunction() == "Focus"
	local UseLocalizationResult = UseLocalizationFunction({ EditBackground = "Feature.Profile.Label.EditBackground" })
	local BackButton = MakeBackButtonFunction(p1.onClose)
	
	return ReactModule.createElement(View, {
		tag = "size-full-1200",
		ZIndex = 2,
		LayoutOrder = p1.layoutOrder
	}, {
		headerBar = ReactModule.createElement(HeaderBar, {
			isSecondary = true,
			backgroundTransparency = 1,
			barHeight = 48,
			title = UseLocalizationResult.EditBackground,
			renderLeft = if IsFocus then nil else BackButton
		})
	})
end