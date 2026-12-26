-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.5ms ]]

local RoduxGames = script:FindFirstAncestor("RoduxGames")
local TModule = require(RoduxGames.Parent.t)
local CreatorType = require(RoduxGames.Enums).CreatorType
local Module = {}

function Module.new(CreatorInfo)
	-- upvalues: Module (copy)
	assert(Module.isValid(CreatorInfo))
	Module.__index = Module
	setmetatable(CreatorInfo, Module)
	
	return CreatorInfo
end

function Module.mock(p1)
	-- upvalues: Module (copy), CreatorType (copy)
	local p2 = p1 or {}
	
	return (Module.new({
		creatorId = p2.creatorId or "creatorId",
		creatorName = p2.creatorName or "creatorName",
		creatorType = p2.creatorType or CreatorType.User
	}))
end

function Module.format(p1)
	-- upvalues: Module (copy), CreatorType (copy)
	return (Module.new({
		creatorId = tostring(p1.id),
		creatorName = p1.name,
		creatorType = CreatorType.fromRawValue(p1.type)
	}))
end

Module.isValid = TModule.strictInterface({
	creatorId = TModule.string,
	creatorName = TModule.string,
	creatorType = TModule.userdata
})

return Module