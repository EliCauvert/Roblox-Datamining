-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local VirtualEvents = script:FindFirstAncestor("VirtualEvents")
local _ = require(VirtualEvents.Parent.GraphQLServer)
local ConstantsModule = require(VirtualEvents.constants)
local _ = require(VirtualEvents.Parent.AppBlox)
local FFlagLuaAppLimitEventThumbnailToOneModule = require(VirtualEvents.Flags.FFlagLuaAppLimitEventThumbnailToOne)

return function(List)
	-- upvalues: FFlagLuaAppLimitEventThumbnailToOneModule (copy), ConstantsModule (copy)
	local List1 = {}
	
	if List then
		for _, Value in List do
			if Value.assetType == "Image" and Value.imageId then
				table.insert(List1, {
					isYouTubeVideo = false,
					imageId = ("rbxassetid://%s"):format(Value.imageId)
				})
			end
		end
	end
	return if #List1 > 0 then if FFlagLuaAppLimitEventThumbnailToOneModule then { List1[1] } else List1 else {
		{
			isYouTubeVideo = false,
			imageId = ConstantsModule.DEFAULT_EVENT_THUMBNAIL
		}
	}
end