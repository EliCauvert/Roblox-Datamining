-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local ReactModule = require(AvatarWorkshop.Parent.React)
local FFlagAvatarWorkshopPreviewCategoryFocusModule = require(AvatarWorkshop.Flags.FFlagAvatarWorkshopPreviewCategoryFocus)
local CurrentAvatarPreviewViewModule = require(script.Parent.CurrentAvatarPreviewView)
local UseCurrentAvatarPreviewViewModelModule = require(script.Parent.useCurrentAvatarPreviewViewModel)

return function(p1)
	-- upvalues: UseCurrentAvatarPreviewViewModelModule (copy), FFlagAvatarWorkshopPreviewCategoryFocusModule (copy), ReactModule (copy), CurrentAvatarPreviewViewModule (copy)
	local UseCurrentAvatarPreviewViewModelModuleResult = UseCurrentAvatarPreviewViewModelModule(if FFlagAvatarWorkshopPreviewCategoryFocusModule then p1 else nil)
	
	return ReactModule.createElement(CurrentAvatarPreviewViewModule, UseCurrentAvatarPreviewViewModelModuleResult)
end