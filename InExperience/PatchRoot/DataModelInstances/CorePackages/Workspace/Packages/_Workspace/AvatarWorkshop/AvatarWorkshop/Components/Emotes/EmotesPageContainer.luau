local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local ReactModule = require(AvatarWorkshop.Parent.React)
local _ = require(AvatarWorkshop.Constants.InventoryPagesData)
local UseNavigationModule = require(AvatarWorkshop.Hooks.useNavigation)
local _ = require(script.Parent.EmotesPageTypes)
local EmotesPageViewModule = require(script.Parent.EmotesPageView)
local UseEmotesPageViewModelModule = require(script.Parent.useEmotesPageViewModel)

return function(_)
	-- upvalues: UseNavigationModule (copy), UseEmotesPageViewModelModule (copy), ReactModule (copy), EmotesPageViewModule (copy)
	return ReactModule.createElement(EmotesPageViewModule, (UseEmotesPageViewModelModule({ pageData = UseNavigationModule().getParam("pageData") })))
end