-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.5ms ]]

local Parent = script:FindFirstAncestor("AppChat").Parent
local CryoModule = require(Parent.Cryo)
local DataHydrationModule = require(Parent.DataHydration)
local ReactModule = require(Parent.React)
local SignalsModule = require(Parent.Signals)
local DataStatus = DataHydrationModule.DataStatus
local GetAndFetchUserNamesFunction = DataHydrationModule.UserProfile.getAndFetchUserNames
local GetAndFetchUserNamesByUserIdsFunction = DataHydrationModule.UserProfile.getAndFetchUserNamesByUserIds
local UseSignalStateFunction = require(Parent.SignalsReact).useSignalState
local FFlagHomeFriendNamesUseUserProfileHydration = require(Parent.SharedFlags).FFlagHomeFriendNamesUseUserProfileHydration
local Data = { status = DataStatus.Ready, namesByUserId = {} }

local function nonEmpty(CombinedName) --[[ Line: 37 | Recovered 2 calls inlined by the compiler ]]
	return if CombinedName == "" then nil else CombinedName
end

return function(p1)
	-- upvalues: CryoModule (copy), ReactModule (copy), FFlagHomeFriendNamesUseUserProfileHydration (copy), GetAndFetchUserNamesByUserIdsFunction (copy), SignalsModule (copy), Data (copy), GetAndFetchUserNamesFunction (copy), DataStatus (copy), UseSignalStateFunction (copy), nonEmpty (copy)
	local Joined = table.concat(CryoModule.List.filter(p1, function(p2): boolean
		return tonumber(p2) ~= nil
	end), ",")
	
	return UseSignalStateFunction((ReactModule.useMemo(function()
		-- upvalues: FFlagHomeFriendNamesUseUserProfileHydration (upval), GetAndFetchUserNamesByUserIdsFunction (upval), Joined (copy), SignalsModule (upval), Data (upval), GetAndFetchUserNamesFunction (upval), DataStatus (upval), nonEmpty (upval)
		if FFlagHomeFriendNamesUseUserProfileHydration then
			return GetAndFetchUserNamesByUserIdsFunction(string.split(Joined, ","))
		end
		if Joined == "" then
			return SignalsModule.createComputed(function()
				-- upvalues: Data (upval)
				return Data
			end)
		end
		local T = {}
		
		for _, Value in string.split(Joined, ",") do
			T[Value] = GetAndFetchUserNamesFunction(Value)
		end
		return SignalsModule.createComputed(function(p2)
			-- upvalues: DataStatus (upval), T (copy), nonEmpty (upval)
			local Ready = DataStatus.Ready
			local NamesByUserId = {}
			
			for i, Value in T do
				local StatusResult = Value.status(p2)
				
				if StatusResult == DataStatus.NotReady then
					Ready = DataStatus.NotReady
				elseif StatusResult == DataStatus.Failed and Ready == DataStatus.Ready then
					Ready = DataStatus.Failed
				end
				local NamesResult = Value.names(p2)
				
				if NamesResult then
					local CombinedName = NamesResult.combinedName
					local NonEmptyResult = nonEmpty(CombinedName)
					local Username = NamesResult.username
					NamesByUserId[i] = {
						combinedName = NonEmptyResult,
						username = nonEmpty(Username)
					}
				end
			end
			return { status = Ready, namesByUserId = NamesByUserId }
		end)
	end, { Joined })))
end