-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local ConstantsModule = require(script:FindFirstAncestor("UserLib").Utils.Constants)
local Module = {
	new = function()
		-- upvalues: ConstantsModule (copy)
		return {
			thumbnailType = ConstantsModule.RbxAvatarThumbnailTypesFromEnum.HeadShot,
			thumbnailSize = ConstantsModule.RbxThumbnailSizes.Size150x150
		}
	end
}

function Module.fromData(ThumbnailType, ThumbnailSize)
	-- upvalues: Module (copy)
	local NewModule = Module.new()
	NewModule.thumbnailType = ThumbnailType
	NewModule.thumbnailSize = ThumbnailSize
	
	return NewModule
end

return Module