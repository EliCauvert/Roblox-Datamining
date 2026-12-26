-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 5.3ms ]]

local DataHydration = script:FindFirstAncestor("DataHydration")
local Parent = DataHydration.Parent
local DiscoveryUtilsModule = require(Parent.DiscoveryUtils)
local LogResponseErrorFunction = DiscoveryUtilsModule.logResponseError
local DiscoveryEventErrorLogger = DiscoveryUtilsModule.DiscoveryEventErrorLogger
local SignalsModule = require(Parent.Signals)
local StatusCodes = require(Parent.Http).StatusCodes
local CreateDataCacheModule = require(DataHydration.createDataCache)
local _ = require(DataHydration.DataHydrationTypes)
local DataHydrationUtilsModule = require(DataHydration.DataHydrationUtils)
local FFlagDataHydrationAccountReset = require(Parent.SharedFlags).FFlagDataHydrationAccountReset
local GamePassVoteDerivedFieldsModule = require(script.Parent.GamePassVoteDerivedFields)
local _ = require(script.Parent.GamePassVoteStoreTypes)
local RequestGamePassVoteModule = require(script.Parent.requestGamePassVote)

local function countFor(UserVote, Enabled): number --[[ Line: 26 | Recovered 4 calls inlined by the compiler ]]
	return if UserVote == Enabled then 1 else 0
end

local function applyUserVote(DataResult, UserVote)
	-- upvalues: countFor (copy)
	return {
		totalUpVotes = math.max(0, DataResult.totalUpVotes - countFor(DataResult.userVote, true) + countFor(UserVote, true)),
		totalDownVotes = math.max(0, DataResult.totalDownVotes - countFor(DataResult.userVote, false) + countFor(UserVote, false)),
		userVote = UserVote
	}
end

return function(p1)
	-- upvalues: DataHydrationUtilsModule (copy), CreateDataCacheModule (copy), FFlagDataHydrationAccountReset (copy), SignalsModule (copy), applyUserVote (copy), RequestGamePassVoteModule (copy), StatusCodes (copy), LogResponseErrorFunction (copy), DiscoveryEventErrorLogger (copy), GamePassVoteDerivedFieldsModule (copy)
	local ObserveLocalPlayerUserId = p1 and p1.observeLocalPlayerUserId or DataHydrationUtilsModule.observeLocalPlayerUserId
	local DataCacheModule = CreateDataCacheModule(nil, nil, if FFlagDataHydrationAccountReset then { observeLocalUser = false } else nil)
	local T = {}
	local Tbl = {}
	local Tbl1 = {}
	local Tbl2 = {}
	local T1 = {}
	local Count = 0
	
	local function nextSequence(Key): number --[[ Line: 69 | Recovered 4 calls inlined by the compiler ]]
		-- upvalues: T (copy)
		local A = (T[Key] or 0) + 1
		T[Key] = A
		
		return A
	end
	
	local function confirm(Key, p2, p3) --[[ Line: 75 | Recovered 2 calls inlined by the compiler ]]
		-- upvalues: T1 (copy), Tbl2 (copy)
		if (T1[Key] or 0) < p3 then
			Tbl2[Key] = p2
			T1[Key] = p3
		end
	end
	
	local function showConfirmedUnlessPending(GamePassId) --[[ Line: 82 | Recovered 1 call inlined by the compiler ]]
		-- upvalues: Tbl2 (copy), Tbl1 (copy), DataCacheModule (copy)
		local Entry = Tbl2[GamePassId]
		
		if Entry and not Tbl1[GamePassId] then
			DataCacheModule.replaceItem(GamePassId, Entry)
		end
	end
	
	local function updateGamePassVotes(List)
		-- upvalues: T (copy), T1 (copy), Tbl2 (copy), Tbl1 (copy), DataCacheModule (copy), confirm (copy), nextSequence (copy)
		local T2 = {}
		
		for i, Value in List do
			confirm(i, Value, nextSequence(i))
			if not Tbl1[i] then
				T2[i] = Value
			end
		end
		DataCacheModule.replaceItems(T2)
	end
	
	local function markGamePassVoteUnavailable(Key)
		-- upvalues: Tbl2 (copy), T1 (copy), T (copy), DataCacheModule (copy), nextSequence (copy)
		Tbl2[Key] = nil
		T1[Key] = nextSequence(Key)
		DataCacheModule.replaceItem(Key, nil)
	end
	
	local function updateUserVote(Key, UserVote, p2)
		-- upvalues: SignalsModule (upval), T (copy), Count (ref), Tbl (copy), Tbl1 (copy), Tbl2 (copy), DataCacheModule (copy), applyUserVote (upval), RequestGamePassVoteModule (upval), T1 (copy), StatusCodes (upval), LogResponseErrorFunction (upval), DiscoveryEventErrorLogger (upval), nextSequence (copy), showConfirmedUnlessPending (copy), confirm (copy)
		local Signal, Signal2 = SignalsModule.createSignal(nil)
		local NextSequenceResult: number = nextSequence(Key)
		local Count1 = Count
		Tbl[Key] = NextSequenceResult
		Tbl1[Key] = true
		
		local function settle() --[[ Line: 121 | Recovered 2 calls inlined by the compiler ]]
			-- upvalues: Tbl (upval), Key (copy), NextSequenceResult (copy), Tbl1 (upval), Tbl2 (upval), DataCacheModule (upval), showConfirmedUnlessPending (upval)
			if Tbl[Key] == NextSequenceResult then
				Tbl1[Key] = nil
			end
			showConfirmedUnlessPending(Key)
		end
		
		local DataResult = DataCacheModule.getItem(Key).data(false)
		
		if DataResult and not p2 then
			DataCacheModule.replaceItem(Key, (applyUserVote(DataResult, UserVote)))
		end
		RequestGamePassVoteModule(Key, UserVote):andThen(function(Result)
			-- upvalues: Tbl (upval), Key (copy), NextSequenceResult (copy), UserVote (copy), T (upval), T1 (upval), Tbl2 (upval), Tbl1 (upval), DataCacheModule (upval), Signal2 (copy), settle (copy), confirm (upval), nextSequence (upval)
			local Data = {
				totalUpVotes = Result.upVotes,
				totalDownVotes = Result.downVotes,
				userVote = UserVote
			}
			local NextSequenceResult1 = nil
			
			if Tbl[Key] == NextSequenceResult then
				NextSequenceResult1 = nextSequence(Key)
			else
				NextSequenceResult1 = NextSequenceResult
			end
			confirm(Key, Data, NextSequenceResult1)
			settle()
			Signal2({ type = "success" })
		end, function(p3)
			-- upvalues: Tbl (upval), Key (copy), NextSequenceResult (copy), StatusCodes (upval), LogResponseErrorFunction (upval), DiscoveryEventErrorLogger (upval), Tbl1 (upval), Tbl2 (upval), DataCacheModule (upval), Count1 (copy), Count (upval), Signal2 (copy), settle (copy)
			local IsEntryMatch = Tbl[Key] == NextSequenceResult
			local IsRefused: boolean = type(p3) == "table" and p3.refused == true
			local StatusCode = if type(p3) == "table" then p3.StatusCode else nil
			local FloodCheckThresholdMet = if StatusCode == StatusCodes.TOO_MANY_REQUESTS then "FloodCheckThresholdMet" elseif type(p3) == "table" then p3.reasonForNotVoteable else nil
			
			if not IsRefused then
				LogResponseErrorFunction("voting-api/vote/game-pass", { StatusCode = StatusCode })
				DiscoveryEventErrorLogger.reportError("GamePassVoteStore", "Failed to update game pass vote", { gamePassId = Key, statusCode = StatusCode })
			end
			settle()
			if Count1 ~= Count then
				Signal2({ type = "superseded" })
				
				return
			end
			if IsRefused or IsEntryMatch then
				Signal2({
					type = "error",
					reasonForNotVoteable = FloodCheckThresholdMet
				})
			else
				Signal2({ type = "superseded" })
			end
		end)
		
		return Signal
	end
	
	local function clear()
		-- upvalues: Count (ref), T (copy), T1 (copy), Tbl2 (copy), Tbl (copy), Tbl1 (copy), DataCacheModule (copy)
		Count += 1
		
		for i, Value in T do
			T[i] = Value + 1
			T1[i] = Value + 1
		end
		table.clear(Tbl2)
		table.clear(Tbl)
		table.clear(Tbl1)
		DataCacheModule.clear()
	end
	
	local Callback = ObserveLocalPlayerUserId(clear)
	
	return {
		getGamePassVote = function(p2)
			-- upvalues: DataCacheModule (copy)
			return (DataCacheModule.getItem(p2))
		end,
		updateGamePassVotes = updateGamePassVotes,
		markGamePassVoteUnavailable = markGamePassVoteUnavailable,
		updateUserVote = updateUserVote,
		calculateDerivedField = GamePassVoteDerivedFieldsModule.calculateDerivedField,
		clear = clear,
		dispose = function()
			-- upvalues: Callback (copy), DataCacheModule (copy)
			Callback()
			DataCacheModule.dispose()
		end
	}
end