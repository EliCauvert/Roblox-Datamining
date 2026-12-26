-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.7ms ]]

local AvatarExperienceProfilePictureEditor = script:FindFirstAncestor("AvatarExperienceProfilePictureEditor")
local Parent = AvatarExperienceProfilePictureEditor.Parent
local ReactModule = require(Parent.React)
local FFlagEditProfileFramesEnabled = require(Parent.SharedFlags).FFlagEditProfileFramesEnabled
local EnumsModule = require(AvatarExperienceProfilePictureEditor.Common.Enums)
local EditProfileImageHelpersModule = require(AvatarExperienceProfilePictureEditor.Utils.editProfileImageHelpers)

return function(p1)
	-- upvalues: ReactModule (copy), EditProfileImageHelpersModule (copy), FFlagEditProfileFramesEnabled (copy), EnumsModule (copy)
	local UseStateResult, UseStateResult2 = ReactModule.useState((EditProfileImageHelpersModule.getInitialActiveView(p1.mode)))
	local HasOnTitleBack = EditProfileImageHelpersModule.hasOnTitleBack(UseStateResult, p1.mode)
	local IsModeMatch: boolean = FFlagEditProfileFramesEnabled and (UseStateResult == "frames" and p1.mode == EnumsModule.EditProfileImageMode.FramesOnly)
	local UseResult = ReactModule.useCallback(function()
		-- upvalues: UseStateResult2 (copy)
		UseStateResult2("emotes")
	end, {})
	local UseResult1 = ReactModule.useCallback(function()
		-- upvalues: UseStateResult2 (copy)
		UseStateResult2("frames")
	end, {})
	local UseResult2 = ReactModule.useCallback(function()
		-- upvalues: UseStateResult2 (copy)
		UseStateResult2("combined")
	end, {})
	
	return {
		activeView = UseStateResult,
		isFramesOnlyEntry = IsModeMatch,
		titleBackAvailable = HasOnTitleBack,
		onExpandEmotes = UseResult,
		onExpandFrames = UseResult1,
		onReturnToCombined = UseResult2,
		onTitleBack = if HasOnTitleBack then UseResult2 else nil
	}
end