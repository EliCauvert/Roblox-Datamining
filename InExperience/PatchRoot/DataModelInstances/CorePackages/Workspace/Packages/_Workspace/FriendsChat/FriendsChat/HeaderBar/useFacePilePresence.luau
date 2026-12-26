-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.2ms ]]

local FriendsChat = script:FindFirstAncestor("FriendsChat")
local Parent = FriendsChat.Parent
local ReactModule = require(Parent.React)
local SignalsModule = require(Parent.Signals)
local SignalsReactModule = require(Parent.SignalsReact)
local FoundationModule = require(Parent.Foundation)
local DataHydrationModule = require(Parent.DataHydration)
local FFlagFriendsChatFacePileGroupPresenceModule = require(FriendsChat.Flags.FFlagFriendsChatFacePileGroupPresence)
local UserPresence = FoundationModule.Enums.UserPresence
local PresenceType = DataHydrationModule.Presence.PresenceEnums.PresenceType
local GetResult = DataHydrationModule.Presence.PresenceStore.get()

local function toUserPresence(UserPresenceType) --[[ Line: 33 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: PresenceType (copy), UserPresence (copy)
	return if UserPresenceType == PresenceType.InGame then UserPresence.InExperience elseif UserPresenceType == PresenceType.InStudio or UserPresenceType == PresenceType.Online then UserPresence.Active else UserPresence.None
end

local function aggregateGroupPresence(List, p1)
	-- upvalues: GetResult (copy), PresenceType (copy), UserPresence (copy)
	local Flag = false
	local Flag1 = false
	
	for _, Value in List do
		local DataResult = GetResult.GetPresenceByUserId((tostring(Value))).data(p1)
		
		if DataResult then
			local UserPresenceType = DataResult.userPresenceType
			
			if UserPresenceType == PresenceType.InGame or UserPresenceType == PresenceType.InStudio then
				Flag = true
			elseif UserPresenceType == PresenceType.Online then
				Flag1 = true
			end
		end
	end
	return if Flag then UserPresence.InExperience elseif Flag1 then UserPresence.Active else UserPresence.None
end

return function(Entry)
	-- upvalues: FFlagFriendsChatFacePileGroupPresenceModule (copy), ReactModule (copy), SignalsModule (copy), aggregateGroupPresence (copy), UserPresence (copy), GetResult (copy), PresenceType (copy), SignalsReactModule (copy), toUserPresence (copy)
	local Entry1 = Entry[1]
	local Enabled: boolean = FFlagFriendsChatFacePileGroupPresenceModule and #Entry >= 2
	
	return (SignalsReactModule.useSignalState((ReactModule.useMemo(function()
		-- upvalues: SignalsModule (upval), Enabled (copy), aggregateGroupPresence (upval), Entry (copy), Entry1 (copy), UserPresence (upval), GetResult (upval), PresenceType (upval), toUserPresence (upval)
		return SignalsModule.createComputed(function(p2)
			-- upvalues: Enabled (upval), aggregateGroupPresence (upval), Entry (upval), Entry1 (upval), UserPresence (upval), GetResult (upval), PresenceType (upval), toUserPresence (upval)
			if Enabled then
				return (aggregateGroupPresence(Entry, p2))
			elseif Entry1 == nil then
				return UserPresence.None
			else
				local DataResult = GetResult.GetPresenceByUserId((tostring(Entry1))).data(p2)
				local UserPresenceType = if DataResult then DataResult.userPresenceType else nil
				
				return toUserPresence(UserPresenceType)
			end
		end)
	end, {
		if Enabled then table.concat(Entry, ",") elseif Entry1 == nil then "" else tostring(Entry1)
	}))))
end