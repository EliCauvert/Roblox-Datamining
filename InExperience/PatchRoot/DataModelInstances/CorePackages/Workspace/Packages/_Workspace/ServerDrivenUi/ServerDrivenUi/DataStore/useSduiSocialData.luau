-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.0ms ]]

local Parent = script:FindFirstAncestor("ServerDrivenUi").Parent
local ReactModule = require(Parent.React)
local SignalsModule = require(Parent.Signals)
local PresenceType = require(Parent.DataHydration).Presence.PresenceEnums.PresenceType
local UseSelectorFunction = require(Parent.RoactUtils).Hooks.RoactRodux.useSelector
local _ = require(Parent.SduiCoreSystem)
local UseGetOnlineFriendsFunction = require(Parent.FriendsHydrationReact).useGetOnlineFriends
local FFlagSduiSocialDataMigrateOffLegacyPresence = require(Parent.SharedFlags).FFlagSduiSocialDataMigrateOffLegacyPresence

local function useOnlineFriendsInGameByUniverseId()
	-- upvalues: UseGetOnlineFriendsFunction (copy), ReactModule (copy), PresenceType (copy)
	local UseGetOnlineFriendsResult = UseGetOnlineFriendsFunction()
	
	return ReactModule.useMemo(function()
		-- upvalues: UseGetOnlineFriendsResult (copy), PresenceType (upval)
		local T = {}
		
		for _, Value in UseGetOnlineFriendsResult or {} do
			local Presence = Value.presence
			
			if Presence and Presence.userPresenceType == PresenceType.InGame and Presence.universeId and Presence.universeId ~= "" then
				local Entry = T[Presence.universeId] or {}
				Entry[Value.id] = Value.id
				T[Presence.universeId] = Entry
			end
		end
		return T
	end, { UseGetOnlineFriendsResult })
end

local function useFriendsInGame()
	-- upvalues: UseSelectorFunction (copy), ReactModule (copy)
	local UseSelectorResult = UseSelectorFunction(function(p1)
		return p1.LocalUserId
	end)
	local UseSelectorResult1 = UseSelectorFunction(function(p1)
		return p1.InGameUsersByGame
	end)
	
	return ReactModule.useMemo(function()
		-- upvalues: UseSelectorResult1 (copy), UseSelectorResult (copy)
		local T = {}
		
		for i, Value in UseSelectorResult1 do
			local T1 = {}
			
			for i1, _ in Value do
				if i1 ~= tostring(UseSelectorResult) then
					T1[i1] = i1
				end
			end
			if next(T1) then
				T[tostring(i)] = T1
			end
		end
		return T
	end, { UseSelectorResult, UseSelectorResult1 })
end

return function()
	-- upvalues: ReactModule (copy), SignalsModule (copy), FFlagSduiSocialDataMigrateOffLegacyPresence (copy), useOnlineFriendsInGameByUniverseId (copy), useFriendsInGame (copy)
	local UseMemoResult, UseMemoResult2 = ReactModule.useMemo(function()
		-- upvalues: SignalsModule (upval)
		return SignalsModule.createSignal({})
	end, {})
	UseMemoResult2(if FFlagSduiSocialDataMigrateOffLegacyPresence then useOnlineFriendsInGameByUniverseId() else useFriendsInGame())
	
	return ReactModule.useMemo(function()
		-- upvalues: UseMemoResult (copy)
		return { getInGameFriendsByGame = UseMemoResult }
	end, { UseMemoResult })
end