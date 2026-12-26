-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.3ms ]]

local ConstantsModule = require(script.Parent.Parent.Constants)

return function(p1)
	-- upvalues: ConstantsModule (copy)
	local DefaultDistanceScale = ConstantsModule.DefaultDistanceScale
	local DefaultYRotDeg = ConstantsModule.DefaultYRotDeg
	local DefaultFieldOfViewDeg = ConstantsModule.DefaultFieldOfViewDeg
	local EmoteAssetId: string? = nil
	local AvatarThumbnailCustomizations = p1 and p1.avatarThumbnailCustomizations
	
	if AvatarThumbnailCustomizations then
		for _, AvatarThumbnailCustomization in AvatarThumbnailCustomizations do
			if AvatarThumbnailCustomization.thumbnailType == ConstantsModule.CloseupThumbnailTypeApi then
				if AvatarThumbnailCustomization.emoteAssetId and AvatarThumbnailCustomization.emoteAssetId ~= 0 then
					EmoteAssetId = tostring(AvatarThumbnailCustomization.emoteAssetId)
				end
				local Camera = AvatarThumbnailCustomization.camera
				
				if not Camera then break end
				local DistanceScale = Camera.distanceScale
				
				if typeof(DistanceScale) == "number" and DistanceScale ~= -1 then
					DefaultDistanceScale = DistanceScale
				end
				if typeof(Camera.yRotDeg) == "number" then
					DefaultYRotDeg = Camera.yRotDeg
				end
				if not (typeof(Camera.fieldOfViewDeg) == "number" and Camera.fieldOfViewDeg > 0) then break end
				DefaultFieldOfViewDeg = Camera.fieldOfViewDeg
				break
			end
		end
	end
	return {
		distanceScale = DefaultDistanceScale,
		yRotDeg = DefaultYRotDeg,
		fieldOfViewDeg = DefaultFieldOfViewDeg,
		emoteAssetId = EmoteAssetId
	}
end