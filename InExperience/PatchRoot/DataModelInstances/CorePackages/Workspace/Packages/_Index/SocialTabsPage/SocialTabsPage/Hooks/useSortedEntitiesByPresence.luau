-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.1ms ]]

local Parent = script:FindFirstAncestor("SocialTabsPage").Parent
local ReactModule = require(Parent.React)
local SignalsModule = require(Parent.Signals)
local SignalsReactModule = require(Parent.SignalsReact)
local DataHydrationModule = require(Parent.DataHydration)
local GetResult = DataHydrationModule.Presence.PresenceStore.get()
local PresenceType = DataHydrationModule.Presence.PresenceEnums.PresenceType
local Map = {
	[PresenceType.InGame] = 3,
	[PresenceType.Online] = 2,
	[PresenceType.InStudio] = 1,
	[PresenceType.Offline] = 0
}

local function getStorePresenceWeight(UserPresenceType) --[[ Line: 23 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: Map (copy)
	return Map[UserPresenceType] or 0
end

local function usersOrderEqual(List, p1): boolean
	if List == p1 then
		return true
	end
	if not List or not p1 or #List ~= #p1 then
		return false
	end
	for i, Value in List do
		if Value.id ~= p1[i].id then
			return false
		end
	end
	return true
end

return function(Users)
	-- upvalues: ReactModule (copy), SignalsModule (copy), GetResult (copy), PresenceType (copy), Map (copy), usersOrderEqual (copy), SignalsReactModule (copy), getStorePresenceWeight (copy)
	return SignalsReactModule.useSignalState((ReactModule.useMemo(function()
		-- upvalues: SignalsModule (upval), Users (copy), GetResult (upval), PresenceType (upval), Map (upval), usersOrderEqual (upval), getStorePresenceWeight (upval)
		return SignalsModule.createComputed(function(p2)
			-- upvalues: Users (upval), GetResult (upval), PresenceType (upval), Map (upval), getStorePresenceWeight (upval)
			if #Users == 0 then
				return Users
			end
			local List = {}
			
			for OriginalIndex, User in Users do
				local DataResult = GetResult.GetPresenceByUserId((tostring(User.id))).data(p2)
				table.insert(List, {
					user = User,
					weight = getStorePresenceWeight(if DataResult then DataResult.userPresenceType else PresenceType.Offline),
					originalIndex = OriginalIndex
				})
			end
			table.sort(List, function(A, B): boolean
				return if A.weight == B.weight then A.originalIndex < B.originalIndex else B.weight < A.weight
			end)
			local Users1 = {}
			
			for _, Value in List do
				table.insert(Users1, Value.user)
			end
			return Users1
		end, usersOrderEqual)
	end, { Users })))
end