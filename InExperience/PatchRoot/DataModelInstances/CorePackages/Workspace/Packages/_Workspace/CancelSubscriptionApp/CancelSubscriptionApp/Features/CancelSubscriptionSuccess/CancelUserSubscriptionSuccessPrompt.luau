-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local Parent = script:FindFirstAncestor("CancelSubscriptionApp").Parent
local ReactModule = require(Parent.React)
local UIBloxModule = require(Parent.UIBlox)
local Toast = UIBloxModule.App.Dialog.Toast
local UseLocalizationFunction = require(Parent.Localization).Hooks.useLocalization
local IconsLogoBlock = UIBloxModule.App.ImageSet.Images["icons/logo/block"]
local Config = {
	heading = "CoreScripts.CancelUserSubscriptionPrompt.SuccessPrompt.Heading"
}

return function(p1)
	-- upvalues: UseLocalizationFunction (copy), Config (copy), ReactModule (copy), Toast (copy), IconsLogoBlock (copy)
	return ReactModule.createElement(Toast, {
		duration = 3,
		layoutOrder = 1,
		show = true,
		toastContent = {
			swipeUpDismiss = true,
			toastTitle = UseLocalizationFunction(Config).heading,
			iconImage = IconsLogoBlock,
			onAppeared = function() end,
			onDismissed = p1.onDismissed or function() end
		},
		anchorPoint = Vector2.new(0.5, 0),
		position = UDim2.new(0.5, 0, 0, 20),
		size = UDim2.new(0.5, -24, 0, 0)
	})
end