-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local ReactModule = require(AvatarWorkshop.Parent.React)
local _ = require(AvatarWorkshop.Constants.InventoryPagesData)
local UseNavigationModule = require(AvatarWorkshop.Hooks.useNavigation)
local _ = require(script.Parent.EmotesPageTypes)
local EmotesPageViewModule = require(script.Parent.EmotesPageView)
local UseEmotesPageViewModelModule = require(script.Parent.useEmotesPageViewModel)

return function(_)
	-- upvalues: UseNavigationModule (copy), UseEmotesPageViewModelModule (copy), ReactModule (copy), EmotesPageViewModule (copy)
	local UseEmotesPageViewModelModuleResult = UseEmotesPageViewModelModule({ pageData = UseNavigationModule().getParam("pageData") })
	
	return ReactModule.createElement(EmotesPageViewModule, UseEmotesPageViewModelModuleResult)
end