-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.3ms ]]

local AvatarExperienceProfilePictureEditor = script:FindFirstAncestor("AvatarExperienceProfilePictureEditor")
local Parent = AvatarExperienceProfilePictureEditor.Parent
local ReactModule = require(Parent.React)
local SharedFlagsModule = require(Parent.SharedFlags)
local UseAppPolicyFunction = require(Parent.UniversalAppPolicy).useAppPolicy
local ComputeProfileFramesGatingModule = require(AvatarExperienceProfilePictureEditor.Utils.computeProfileFramesGating)
local GetProfileFrameAmpAccessModule = require(AvatarExperienceProfilePictureEditor.Utils.getProfileFrameAmpAccess)
local FFlagEditProfileFramesEnabled = SharedFlagsModule.FFlagEditProfileFramesEnabled

return function()
	-- upvalues: FFlagEditProfileFramesEnabled (copy), UseAppPolicyFunction (copy), ReactModule (copy), GetProfileFrameAmpAccessModule (copy), ComputeProfileFramesGatingModule (copy)
	local UseAppPolicyResult = UseAppPolicyFunction(function(p1)
		return p1.getDisableBlackbirdEntrypoints()
	end)
	local UseStateResult, UseStateResult2 = ReactModule.useState(nil)
	local UseStateResult1, UseStateResult2_1 = ReactModule.useState(false)
	local UseResult = ReactModule.useCallback(function()
		-- upvalues: FFlagEditProfileFramesEnabled (copy), UseStateResult2 (copy), UseStateResult2_1 (copy), GetProfileFrameAmpAccessModule (upval)
		if FFlagEditProfileFramesEnabled then
			UseStateResult2_1(true)
			UseStateResult2(GetProfileFrameAmpAccessModule())
			UseStateResult2_1(false)
		else
			UseStateResult2(nil)
			UseStateResult2_1(false)
		end
	end, { FFlagEditProfileFramesEnabled })
	ReactModule.useEffect(function()
		-- upvalues: UseResult (copy)
		UseResult()
	end, { UseResult })
	local Access = if UseStateResult then UseStateResult.access else nil
	local ProfileFramesGatingModule = ComputeProfileFramesGatingModule(FFlagEditProfileFramesEnabled, UseAppPolicyResult, if Access then Access.granted else false, if Access then Access.canUpsell else false, if UseStateResult then UseStateResult.hasError else false)
	
	return {
		shouldShowFrames = ProfileFramesGatingModule.shouldShowFrames,
		shouldShowUpsell = ProfileFramesGatingModule.shouldShowUpsell,
		canEquipFrame = ProfileFramesGatingModule.canEquipFrame,
		ampAccessError = ProfileFramesGatingModule.ampAccessError,
		plusPurchasingBlocked = UseAppPolicyResult,
		ampAccess = Access,
		isAmpLoading = UseStateResult1,
		refetchAmpAccess = UseResult
	}
end