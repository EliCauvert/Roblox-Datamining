-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.8ms ]]

local AvatarExperienceProfilePictureEditor = script:FindFirstAncestor("AvatarExperienceProfilePictureEditor")
local FFlagEditProfileFramesEnabled = require(AvatarExperienceProfilePictureEditor.Parent.SharedFlags).FFlagEditProfileFramesEnabled
local ConstantsModule = require(AvatarExperienceProfilePictureEditor.Constants)
local EnumsModule = require(AvatarExperienceProfilePictureEditor.Common.Enums)

local function toProfileFrameAssetId(SelectedFrameId) --[[ Line: 27 | Recovered 2 calls inlined by the compiler ]]
	-- upvalues: ConstantsModule (copy)
	return if SelectedFrameId == nil then nil elseif SelectedFrameId == ConstantsModule.ProfileFrameNoneId then 0 else tonumber(SelectedFrameId)
end

return {
	buildSavePayloadForActiveView = function(p1, p2)
		-- upvalues: ConstantsModule (copy), toProfileFrameAssetId (copy)
		if p1 == "frames" then
			local SelectedFrameId = p2.selectedFrameId
			
			return {
				emoteAssetId = p2.savedEmoteAssetId,
				profileFrameAssetId = toProfileFrameAssetId(SelectedFrameId)
			}
		end
		if p1 == "emotes" then
			return {
				profileFrameAssetId = nil,
				emoteAssetId = p2.selectedEmoteId
			}
		end
		local Data = { emoteAssetId = p2.selectedEmoteId }
		local ProfileFrameAssetId = nil
		
		if p2.showFrames then
			local SelectedFrameId = p2.selectedFrameId
			ProfileFrameAssetId = toProfileFrameAssetId(SelectedFrameId)
		else
			ProfileFrameAssetId = nil
		end
		Data.profileFrameAssetId = ProfileFrameAssetId
		
		return Data
	end,
	getInitialActiveView = function(FramesOnly): string
		-- upvalues: FFlagEditProfileFramesEnabled (copy), EnumsModule (copy)
		return if FFlagEditProfileFramesEnabled and FramesOnly == EnumsModule.EditProfileImageMode.FramesOnly then "frames" elseif FFlagEditProfileFramesEnabled then "combined" else "emotes"
	end,
	hasOnTitleBack = function(p1, FramesOnly): boolean
		-- upvalues: EnumsModule (copy), FFlagEditProfileFramesEnabled (copy)
		return p1 ~= "combined" and ((p1 ~= "frames" or FramesOnly ~= EnumsModule.EditProfileImageMode.FramesOnly) and (if FFlagEditProfileFramesEnabled then true else false))
	end,
	resolvePostSaveAction = function(p1): string
		return if p1.framesFeatureEnabled and p1.hasOnTitleBack then "returnToCombined" elseif p1.hasOnSaveSuccess then "exitWithSuccessCallback" else "exit"
	end,
	resolveFooterCta = function(p1): string
		return if p1.isFramesOnlyEntry or not p1.isRecommendedEmoteSelected then if p1.isEquipRestrictedFrameSelected then "subscribePlus" else "save" else "purchaseEmote"
	end
}