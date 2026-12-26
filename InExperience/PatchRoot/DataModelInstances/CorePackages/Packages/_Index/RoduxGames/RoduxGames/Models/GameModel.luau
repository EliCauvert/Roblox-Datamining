-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.2ms ]]

local TModule = require(script:FindFirstAncestor("RoduxGames").Parent.t)
local CreatorModelModule = require(script.Parent.CreatorModel)
local Module = {}

function Module.new(p1)
	-- upvalues: Module (copy)
	assert(Module.isValid(p1))
	Module.__index = Module
	setmetatable(p1, Module)
	
	return p1
end

function Module.mock(Creator)
	-- upvalues: Module (copy), CreatorModelModule (copy)
	local Creator1 = Creator or {}
	
	return (Module.new({
		experienceId = Creator1.experienceId or "experienceId",
		name = Creator1.name or "name",
		description = Creator1.description or "description",
		price = Creator1.price or 666,
		rootPlaceId = Creator1.rootPlaceId or "rootPlaceId",
		creator = CreatorModelModule.mock(Creator1.creator),
		maxPlayers = Creator1.maxPlayers or 6,
		playing = Creator1.playing or 1000
	}))
end

function Module.format(Creator)
	-- upvalues: Module (copy), CreatorModelModule (copy)
	return (Module.new({
		experienceId = tostring(Creator.id),
		name = Creator.name,
		description = Creator.description or "",
		price = Creator.price or 0,
		rootPlaceId = tostring(Creator.rootPlaceId),
		creator = CreatorModelModule.format(Creator.creator),
		maxPlayers = Creator.maxPlayers,
		playing = Creator.playing
	}))
end

Module.isValid = TModule.strictInterface({
	experienceId = TModule.string,
	name = TModule.string,
	description = TModule.string,
	price = TModule.number,
	rootPlaceId = TModule.string,
	creator = CreatorModelModule.isValid,
	maxPlayers = TModule.number,
	playing = TModule.number
})

return Module