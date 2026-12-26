-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.4ms ]]

local CreateSignalFunction = require(script.Parent.Parent.Parent.Signals).createSignal
local T = {}

local function defaultRelationship()
	return {
		isBlocked = false,
		friendStatus = nil,
		isFollowing = false
	}
end

local function getOrCreate(Key) --[[ Line: 26 | Recovered 2 calls inlined by the compiler ]]
	-- upvalues: T (ref), CreateSignalFunction (copy)
	if not T[Key] then
		local Signal, Signal2 = CreateSignalFunction({
			isBlocked = false,
			friendStatus = nil,
			isFollowing = false
		})
		T[Key] = { getter = Signal, setter = Signal2 }
	end
	return T[Key]
end

return {
	getPlayerRelationshipReactive = function(p1)
		-- upvalues: T (ref), CreateSignalFunction (copy), getOrCreate (copy)
		return getOrCreate(p1).getter
	end,
	patchPlayerRelationship = function(p1, p2)
		-- upvalues: T (ref), CreateSignalFunction (copy), getOrCreate (copy)
		local OrCreate = getOrCreate(p1)
		local Ter = OrCreate.getter(false)
		OrCreate.setter({
			isBlocked = if p2.isBlocked == nil then Ter.isBlocked else p2.isBlocked,
			friendStatus = if p2.friendStatus == nil then Ter.friendStatus else p2.friendStatus,
			isFollowing = if p2.isFollowing == nil then Ter.isFollowing else p2.isFollowing
		})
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