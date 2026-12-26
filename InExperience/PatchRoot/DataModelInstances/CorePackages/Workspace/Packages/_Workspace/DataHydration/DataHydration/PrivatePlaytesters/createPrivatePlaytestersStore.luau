-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.7ms ]]

local DataHydration = script:FindFirstAncestor("DataHydration")
local PromiseModule = require(DataHydration.Parent.Promise)
local CreateDataCacheModule = require(DataHydration.createDataCache)
local CreateDataResolverModule = require(DataHydration.createDataResolver)
local _ = require(DataHydration.DataHydrationTypes)
local PlaytestersRequestsModule = require(script.Parent.playtestersRequests)
local _ = require(script.Parent.PrivatePlaytestersStoreTypes)
local CreatePlayersGetterCacheModule = require(script.Parent.createPlayersGetterCache)
local FFlagBuildExperiencePlaytesterEligibleRetryModule = require(script.Parent.FFlagBuildExperiencePlaytesterEligibleRetry)

local function splitAddResult(Rejected, List)
	local Added = {}
	local Rejected1 = {}
	
	for _, Value in Rejected do
		if table.find(List, Value) == nil then
			table.insert(Rejected1, Value)
		else
			table.insert(Added, Value)
		end
	end
	return { added = Added, rejected = Rejected1 }
end

local function isSafetyCheckFailure(p1): boolean --[[ Line: 61 | Recovered 1 call inlined by the compiler ]]
	return type(p1) == "table" and p1.responseCode == 51
end

return function(p1)
	-- upvalues: CreateDataCacheModule (copy), CreatePlayersGetterCacheModule (copy), CreateDataResolverModule (copy), PlaytestersRequestsModule (copy), PromiseModule (copy), splitAddResult (copy), FFlagBuildExperiencePlaytesterEligibleRetryModule (copy), isSafetyCheckFailure (copy)
	local p2 = p1 or {}
	local Data = { network = p2.network, baseUrl = p2.baseUrl }
	local DataCacheModule = CreateDataCacheModule()
	local PlayersGetterCacheModule = CreatePlayersGetterCacheModule()
	local DataResolverModule = CreateDataResolverModule({
		supportsMultiGet = false,
		replaceItems = true,
		cache = DataCacheModule,
		fetchFn = function(p3, _)
			-- upvalues: PlaytestersRequestsModule (upval), Data (copy)
			return PlaytestersRequestsModule.fetchPlaytesters(tonumber(p3), Data)
		end,
		onClear = PlayersGetterCacheModule.clear
	})
	
	local function addEligibleAfterSafetyCheckFailure(p3, p4, Rejected, p5)
		-- upvalues: PlaytestersRequestsModule (upval), Data (copy), PromiseModule (upval), DataCacheModule (copy), splitAddResult (upval)
		return PlaytestersRequestsModule.fetchEligiblePlaytesters(p3, Rejected, Data):andThen(function(List)
			-- upvalues: Rejected (copy), PromiseModule (upval), p5 (copy), DataCacheModule (upval), p3 (copy), p4 (copy), PlaytestersRequestsModule (upval), Data (upval), splitAddResult (upval)
			local List1 = {}
			
			for _, Value in Rejected do
				if table.find(List, Value) ~= nil then
					table.insert(List1, Value)
				end
			end
			if #List1 == #Rejected then
				return PromiseModule.reject(p5)
			elseif #List1 == 0 then
				DataCacheModule.replaceItem(tostring(p3), p4)
				
				return { added = {}, rejected = Rejected }
			else
				return PlaytestersRequestsModule.addPlaytester(p3, List1, Data):andThen(function(Result)
					-- upvalues: DataCacheModule (upval), p3 (upval), splitAddResult (upval), Rejected (upval)
					DataCacheModule.replaceItem(tostring(p3), Result)
					
					return (splitAddResult(Rejected, Result))
				end)
			end
		end, function()
			-- upvalues: PromiseModule (upval), p5 (copy)
			return PromiseModule.reject(p5)
		end)
	end
	
	return {
		MAX_INVITES = 10,
		getAndFetchInvitedPlayers = function(p6)
			-- upvalues: DataResolverModule (copy), PlayersGetterCacheModule (copy)
			local AndFetchItem = DataResolverModule.getAndFetchItem((tostring(p6)))
			
			return {
				players = PlayersGetterCacheModule.getFor(AndFetchItem.data),
				status = AndFetchItem.status
			}
		end,
		sendInvites = function(p6, p7, _)
			-- upvalues: PlaytestersRequestsModule (upval), Data (copy), DataCacheModule (copy), PromiseModule (upval), FFlagBuildExperiencePlaytesterEligibleRetryModule (upval), splitAddResult (upval), addEligibleAfterSafetyCheckFailure (copy), isSafetyCheckFailure (upval)
			return PlaytestersRequestsModule.fetchPlaytesters(p6, Data):andThen(function(List)
				-- upvalues: p7 (copy), DataCacheModule (upval), p6 (copy), PromiseModule (upval), FFlagBuildExperiencePlaytesterEligibleRetryModule (upval), PlaytestersRequestsModule (upval), Data (upval), splitAddResult (upval), addEligibleAfterSafetyCheckFailure (upval), isSafetyCheckFailure (upval)
				local Largest = math.max(0, 10 - #List)
				local Rejected = {}
				
				for _, Value in p7 do
					if Largest <= #Rejected then break end
					if table.find(List, Value) == nil then
						table.insert(Rejected, Value)
					end
				end
				if #Rejected == 0 then
					DataCacheModule.replaceItem(tostring(p6), List)
					
					return PromiseModule.resolve({ added = {}, rejected = {} })
				elseif FFlagBuildExperiencePlaytesterEligibleRetryModule then
					return PlaytestersRequestsModule.addPlaytester(p6, Rejected, Data):andThen(function(Result)
						-- upvalues: DataCacheModule (upval), p6 (upval), splitAddResult (upval), Rejected (copy)
						DataCacheModule.replaceItem(tostring(p6), Result)
						
						return (splitAddResult(Rejected, Result))
					end):catch(function(Err)
						-- upvalues: PromiseModule (upval), addEligibleAfterSafetyCheckFailure (upval), p6 (upval), List (copy), Rejected (copy), isSafetyCheckFailure (upval)
						if isSafetyCheckFailure(Err) then
							return addEligibleAfterSafetyCheckFailure(p6, List, Rejected, Err)
						else
							return PromiseModule.reject(Err)
						end
					end)
				else
					return PlaytestersRequestsModule.addPlaytester(p6, Rejected, Data):andThen(function(List)
						-- upvalues: DataCacheModule (upval), p6 (upval), Rejected (copy)
						DataCacheModule.replaceItem(tostring(p6), List)
						local Added = {}
						local Rejected1 = {}
						
						for _, Value in Rejected do
							if table.find(List, Value) == nil then
								table.insert(Rejected1, Value)
							else
								table.insert(Added, Value)
							end
						end
						return { added = Added, rejected = Rejected1 }
					end)
				end
			end)
		end,
		removeInvite = function(p8, p9)
			-- upvalues: PlaytestersRequestsModule (upval), Data (copy), DataCacheModule (copy)
			return PlaytestersRequestsModule.removePlaytester(p8, p9, Data):andThen(function(Result)
				-- upvalues: DataCacheModule (upval), p8 (copy)
				DataCacheModule.replaceItem(tostring(p8), Result)
				
				return Result
			end)
		end
	}
end