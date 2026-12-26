-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.1ms ]]

local ParseCloseupCameraConfigModule = require(script.Parent.parseCloseupCameraConfig)
local ParseProfileFrameAssetIdModule = require(script.Parent.parseProfileFrameAssetId)

local function parseProfileFrameAssetIdFromV4(ProfileFrame)
	-- upvalues: ParseProfileFrameAssetIdModule (copy)
	if ProfileFrame == nil then
		return nil
	end
	local FrameAsset = ProfileFrame.frameAsset or (ProfileFrame.profileFrameAsset or ProfileFrame)
	
	if typeof(FrameAsset) ~= "table" then
		return nil
	end
	local Id = FrameAsset.id or (FrameAsset.assetId or FrameAsset.FrameAssetId)
	
	if typeof(Id) == "number" and Id ~= 0 then
		return (tostring(Id))
	else
		return ParseProfileFrameAssetIdModule({ FrameAssetId = Id })
	end
end

return {
	parseProfileFrameAssetIdFromV4 = parseProfileFrameAssetIdFromV4,
	parseUserAvatarConfigurationsV4 = function(p1)
		-- upvalues: ParseCloseupCameraConfigModule (copy), parseProfileFrameAssetIdFromV4 (copy)
		local AvatarConfigurations = if typeof(p1) == "table" then p1.avatarConfigurations else nil
		
		return {
			closeupCameraConfig = ParseCloseupCameraConfigModule({
				avatarThumbnailCustomizations = if AvatarConfigurations then AvatarConfigurations.thumbnailCustomizations else nil
			}),
			profileFrameAssetId = parseProfileFrameAssetIdFromV4(if AvatarConfigurations then AvatarConfigurations.profileFrame else nil)
		}
	end
}