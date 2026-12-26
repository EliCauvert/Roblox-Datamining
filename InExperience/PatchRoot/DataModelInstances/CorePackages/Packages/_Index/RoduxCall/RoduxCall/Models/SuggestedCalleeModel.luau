-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local RoduxCall = script:FindFirstAncestor("RoduxCall")
local Parent = RoduxCall.Parent
local TModule = require(Parent.t)
local CryoModule = require(Parent.Cryo)
local EnumsModule = require(RoduxCall.Enums)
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
		lastLocation = "",
		userId = p2.userId or 12345,
		userPresenceType = p2.userPresenceType or "Offline"
	}))
end

function Module.format(p1)
	-- upvalues: CryoModule (copy), EnumsModule (copy)
	return CryoModule.Dictionary.join(p1, {
		userPresenceType = EnumsModule.PresenceType[p1.userPresenceType]
	})
end

Module.isValid = TModule.strictInterface({
	userId = TModule.number,
	userPresenceType = function(p1): boolean
		-- upvalues: EnumsModule (copy)
		return EnumsModule.PresenceType[p1] ~= nil
	end,
	lastLocation = TModule.string
})

return Module