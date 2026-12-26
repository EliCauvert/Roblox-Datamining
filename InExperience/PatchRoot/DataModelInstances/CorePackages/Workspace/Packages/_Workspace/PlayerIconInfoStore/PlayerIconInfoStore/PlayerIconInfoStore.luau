-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.8ms ]]

local CreateSignalFunction = require(script.Parent.Parent.Signals).createSignal
local T = {}

local function createDefaultPlayerIconInfo(CreatorId)
	return {
		avatarIcon = nil,
		specialGroupIcon = nil,
		isPlaceOwner = game.CreatorType == Enum.CreatorType.User and CreatorId == game.CreatorId
	}
end

local function getOrCreatePlayerSignal(CreatorId) --[[ Line: 33 | Recovered 3 calls inlined by the compiler ]]
	-- upvalues: T (ref), CreateSignalFunction (copy)
	if not T[CreatorId] then
		local Signal, Signal2 = CreateSignalFunction({
			avatarIcon = nil,
			specialGroupIcon = nil,
			isPlaceOwner = game.CreatorType == Enum.CreatorType.User and CreatorId == game.CreatorId
		})
		T[CreatorId] = { getter = Signal, setter = Signal2 }
	end
	return T[CreatorId]
end

return {
	getPlayerIconInfoReactive = function(p1)
		-- upvalues: T (ref), CreateSignalFunction (copy), getOrCreatePlayerSignal (copy)
		return getOrCreatePlayerSignal(p1).getter
	end,
	setPlayerIconInfo = function(p1, p2)
		-- upvalues: T (ref), CreateSignalFunction (copy), getOrCreatePlayerSignal (copy)
		getOrCreatePlayerSignal(p1).setter(p2)
	end,
	addPlayer = function(p1)
		-- upvalues: T (ref), CreateSignalFunction (copy), getOrCreatePlayerSignal (copy)
		local _ = getOrCreatePlayerSignal(p1)
	end,
	removePlayer = function(Key)
		-- upvalues: T (ref)
		T[Key] = nil
	end,
	cleanUp = function()
		-- upvalues: T (ref)
		T = {}
	end
}