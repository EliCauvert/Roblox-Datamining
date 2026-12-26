-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local Parent = script.Parent.Parent
local IsCreatorStoreAssetTypeModule = require(Parent.Utils.isCreatorStoreAssetType)
local _ = require(Parent.Promise)

return {
	isAssetValid = function(p1)
		-- upvalues: IsCreatorStoreAssetTypeModule (copy)
		return not IsCreatorStoreAssetTypeModule(p1.type) or p1.id and p1.type and p1.typeId and p1.creator
	end,
	fromAsset = function(p1)
		return {
			id = p1.id,
			type = p1.type,
			typeId = p1.typeId,
			creator = p1.creator,
			description = p1.description,
			isPublicDomainEnabled = p1.isPublicDomainEnabled,
			name = p1.name
		}
	end
}