-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.2ms ]]

local TModule = require(script:FindFirstAncestor("RoduxGames").Parent.t)
local Module = {}

function Module.new(p1)
	-- upvalues: Module (copy)
	assert(Module.isValid(p1))
	Module.__index = Module
	setmetatable(p1, Module)
	
	return p1
end

function Module.mock(p1)
	-- upvalues: Module (copy)
	local p2 = p1 or {}
	
	return (Module.new({
		assetTypeId = p2.assetTypeId or 1,
		assetType = p2.assetType or "Image",
		imageId = p2.imageId or 1234567890,
		approved = p2.approved or false
	}))
end

function Module.format(p1)
	-- upvalues: Module (copy)
	return (Module.new({
		assetTypeId = p1.assetTypeId,
		assetType = p1.assetType,
		imageId = p1.imageId,
		videoHash = p1.videoHash,
		videoTitle = p1.videoTitle,
		approved = if p1.approved then p1.approved else false,
		altText = p1.altText
	}))
end

Module.isValid = TModule.strictInterface({
	assetTypeId = TModule.optional(TModule.number),
	assetType = TModule.string,
	imageId = TModule.optional(TModule.number),
	videoHash = TModule.optional(TModule.string),
	videoTitle = TModule.optional(TModule.string),
	approved = TModule.boolean,
	altText = TModule.optional(TModule.string)
})

return Module