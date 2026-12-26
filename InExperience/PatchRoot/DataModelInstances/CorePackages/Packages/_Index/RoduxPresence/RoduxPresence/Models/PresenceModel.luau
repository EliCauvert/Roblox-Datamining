-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.5ms ]]

local RoduxPresence = script:FindFirstAncestor("RoduxPresence")
local Parent = RoduxPresence.Parent
local CryoModule = require(Parent.Cryo)
local TModule = require(Parent.t)
local EnumsModule = require(RoduxPresence.Enums)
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
		gameId = p2.gameId or "Game-OoooOO-Id",
		invisibleModeExpiry = p2.invisibleModeExpiry or "2061-01-01T00:00:00Z",
		lastLocation = p2.lastLocation or "LastLocation",
		lastOnline = p2.lastOnline or "LastOnline-OOOoOO",
		placeId = p2.placeId or 123,
		rootPlaceId = p2.rootPlaceId or 234,
		universeId = p2.universeId or 345,
		userId = p2.userId or 456,
		userPresenceType = p2.userPresenceType or 0
	}))
end

function Module.format(p1)
	-- upvalues: CryoModule (copy), EnumsModule (copy)
	return CryoModule.Dictionary.join(p1, {
		userPresenceType = EnumsModule.PresenceType.fromRawValue(p1.userPresenceType)
	})
end

Module.isValid = TModule.interface({
	gameId = TModule.optional(TModule.string),
	invisibleModeExpiry = TModule.optional(TModule.string),
	lastLocation = TModule.string,
	lastOnline = TModule.string,
	placeId = TModule.optional(TModule.union(TModule.numberPositive, TModule.string)),
	rootPlaceId = TModule.optional(TModule.union(TModule.numberPositive, TModule.string)),
	universeId = TModule.optional(TModule.union(TModule.numberPositive, TModule.string)),
	userId = TModule.union(TModule.numberPositive, TModule.string),
	userPresenceType = function(p1): boolean
		-- upvalues: EnumsModule (copy)
		return EnumsModule.PresenceType.fromRawValue(p1) ~= nil
	end
})

return Module