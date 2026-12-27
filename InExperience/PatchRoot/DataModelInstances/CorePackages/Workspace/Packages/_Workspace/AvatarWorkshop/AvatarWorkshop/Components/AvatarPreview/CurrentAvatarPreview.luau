local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local ReactModule = require(AvatarWorkshop.Parent.React)
local FFlagAvatarWorkshopPreviewCategoryFocusModule = require(AvatarWorkshop.Flags.FFlagAvatarWorkshopPreviewCategoryFocus)
local CurrentAvatarPreviewViewModule = require(script.Parent.CurrentAvatarPreviewView)
local UseCurrentAvatarPreviewViewModelModule = require(script.Parent.useCurrentAvatarPreviewViewModel)

return function(p1)
	-- upvalues: UseCurrentAvatarPreviewViewModelModule (copy), FFlagAvatarWorkshopPreviewCategoryFocusModule (copy), ReactModule (copy), CurrentAvatarPreviewViewModule (copy)
	return ReactModule.createElement(CurrentAvatarPreviewViewModule, (UseCurrentAvatarPreviewViewModelModule(if FFlagAvatarWorkshopPreviewCategoryFocusModule then p1 else nil)))
end