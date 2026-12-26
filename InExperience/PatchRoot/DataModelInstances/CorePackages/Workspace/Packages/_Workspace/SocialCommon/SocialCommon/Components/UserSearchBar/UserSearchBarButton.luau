-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local SocialCommon = script:FindFirstAncestor("SocialCommon")
local Parent = SocialCommon.Parent
local ReactModule = require(Parent.React)
local UIBloxModule = require(Parent.UIBlox)
local UseLocalizationFunction = require(Parent.Localization).Hooks.useLocalization
local ImageSetButton = UIBloxModule.Core.ImageSet.ImageSetButton
local UseIsWideModeModule = require(SocialCommon.Hooks.useIsWideMode)
local UserSearchBarModule = require(SocialCommon.Components.UserSearchBar.UserSearchBar)

return function(p1)
	-- upvalues: UseIsWideModeModule (copy), UseLocalizationFunction (copy), ReactModule (copy), ImageSetButton (copy), UserSearchBarModule (copy)
	local UseIsWideModeModuleResult = UseIsWideModeModule()
	local UseLocalizationResult = UseLocalizationFunction({
		searchPlaceholderText = "Feature.AddFriends.Label.InputPlaceholder.SearchForPeopleAltCapitalization"
	})
	
	return ReactModule.createElement(ImageSetButton, {
		BackgroundTransparency = 1,
		Size = if UseIsWideModeModuleResult then UDim2.fromOffset(400, 48) else UDim2.new(1, 0, 0, 48),
		Position = UDim2.new(0, 0, 0, 0),
		[ReactModule.Event.Activated] = p1.onActivated
	}, {
		SearchBar = ReactModule.createElement(UserSearchBarModule, {
			isDisabled = true,
			searchPlaceholderText = UseLocalizationResult.searchPlaceholderText
		})
	})
end