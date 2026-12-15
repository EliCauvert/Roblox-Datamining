local DataHydration = script:FindFirstAncestor("DataHydration")
local Parent = DataHydration.Parent
local HttpClientModule = require(Parent.HttpClient)
local PromiseModule = require(Parent.Promise)
local _ = require(Parent.Signals)
local FFlagBuildExperienceSuggestedContentRating = require(Parent.SharedFlags).FFlagBuildExperienceSuggestedContentRating
local FFlagBuildExperienceUnreadDotPolish = require(Parent.SharedFlags).FFlagBuildExperienceUnreadDotPolish
local FFlagBuildExperienceUnreadMetrics = require(Parent.SharedFlags).FFlagBuildExperienceUnreadMetrics
local CreateDataCacheModule = require(DataHydration.createDataCache)
local CreateDataResolverModule = require(DataHydration.createDataResolver)
local _ = require(DataHydration.DataHydrationTypes)
local OnTerminalModule = require(script.Parent.onTerminal)
local UnreadGameDotsModule = require(script.Parent.unreadGameDots)
local _ = require(script.Parent.types)
local ClassifyRequestFailureModule = if FFlagBuildExperienceUnreadMetrics then require(script.Parent.classifyRequestFailure) else nil

local function _()
	return require(script.Parent.unreadStoreTelemetry)
end

return function(p1)
	-- upvalues: FFlagBuildExperienceUnreadMetrics (copy), ClassifyRequestFailureModule (copy), PromiseModule (copy), CreateDataCacheModule (copy), CreateDataResolverModule (copy), HttpClientModule (copy), FFlagBuildExperienceUnreadDotPolish (copy), FFlagBuildExperienceSuggestedContentRating (copy), UnreadGameDotsModule (copy), OnTerminalModule (copy)
	local T = if FFlagBuildExperienceUnreadMetrics then {} else nil
	local T1 = if FFlagBuildExperienceUnreadMetrics then {} else nil
	local T2 = if FFlagBuildExperienceUnreadMetrics then {} else nil
	local GetAccountGenerationFunction = nil
	local v1 = nil
	
	local function _(Key, p2)
		-- upvalues: T2 (copy), T (copy)
		T2[Key] = (T2[Key] or 0) + 1
		local Entry = T[Key]
		
		if Entry == nil or Entry == "Other" and p2 ~= nil then
			T[Key] = p2 or "Other"
		end
	end
	
	local _ = function(Callback, Callback1)
		-- upvalues: FFlagBuildExperienceUnreadMetrics (upval), GetAccountGenerationFunction (ref), v1 (ref), T1 (copy), T (copy), T2 (copy), ClassifyRequestFailureModule (upval), PromiseModule (upval)
		return if FFlagBuildExperienceUnreadMetrics then function(Key)
			-- upvalues: GetAccountGenerationFunction (upval), v1 (upval), T1 (upval), T (upval), T2 (upval), Callback1 (copy), Callback (copy), ClassifyRequestFailureModule (upval), PromiseModule (upval)
			local AccountGeneration = if GetAccountGenerationFunction == nil then nil else GetAccountGenerationFunction(false)
			
			if AccountGeneration ~= v1 then
				v1 = AccountGeneration
				table.clear(T1)
			end
			local Entry = T[Key] or (if T1[Key] then "Read" else "First")
			T[Key] = nil
			T1[Key] = true
			local Entry1 = T2[Key] or 0
			local ClockTime = os.clock()
			
			local function report(p2, Failure)
				-- upvalues: T2 (upval), Key (copy), Entry1 (copy), GetAccountGenerationFunction (upval), AccountGeneration (copy), Callback1 (upval), Entry (copy), ClockTime (copy)
				if (T2[Key] or 0) ~= Entry1 or GetAccountGenerationFunction ~= nil and GetAccountGenerationFunction(false) ~= AccountGeneration then return end
				local Summary = nil
				local Count = nil
				
				if p2 ~= nil then
					Summary, Count = Callback1(p2)
				end
				require(script.Parent.unreadStoreTelemetry).reportRefresh({
					request = Key,
					source = Entry,
					durationMs = (os.clock() - ClockTime) * 1000,
					summary = Summary,
					count = Count,
					failure = Failure
				})
			end
			
			return Callback(Key):andThen(function(Result)
				-- upvalues: report (copy)
				report(Result, nil)
				
				return Result
			end, function(p2)
				-- upvalues: report (copy), ClassifyRequestFailureModule (upval), PromiseModule (upval)
				local T = if typeof(p2) == "table" then p2 else {}
				report(nil, ClassifyRequestFailureModule({
					status = "failed",
					errorCode = T.responseCode,
					error = T.errorMessage,
					response = T.response
				}))
				
				return PromiseModule.reject(p2)
			end)
		end else Callback
	end
	
	local function v22()
		-- upvalues: HttpClientModule (upval), p1 (copy)
		return HttpClientModule.asPromise(p1.unreadSummary())
	end
	
	local function v23(p2)
		return p2, nil
	end
	
	local DataResolverModule = CreateDataResolverModule({
		supportsMultiGet = false,
		replaceItems = true,
		cache = CreateDataCacheModule(),
		fetchFn = if FFlagBuildExperienceUnreadMetrics then function(Key)
			-- upvalues: GetAccountGenerationFunction (ref), v1 (ref), T1 (copy), T (copy), T2 (copy), v23 (copy), v22 (copy), ClassifyRequestFailureModule (upval), PromiseModule (upval)
			local AccountGeneration = if GetAccountGenerationFunction == nil then nil else GetAccountGenerationFunction(false)
			
			if AccountGeneration ~= v1 then
				v1 = AccountGeneration
				table.clear(T1)
			end
			local Entry = T[Key] or (if T1[Key] then "Read" else "First")
			T[Key] = nil
			T1[Key] = true
			local Entry1 = T2[Key] or 0
			local ClockTime = os.clock()
			
			local function report(p2, Failure)
				-- upvalues: T2 (upval), Key (copy), Entry1 (copy), GetAccountGenerationFunction (upval), AccountGeneration (copy), v23 (upval), Entry (copy), ClockTime (copy)
				if (T2[Key] or 0) ~= Entry1 or GetAccountGenerationFunction ~= nil and GetAccountGenerationFunction(false) ~= AccountGeneration then return end
				local Summary = nil
				local Count = nil
				
				if p2 ~= nil then
					Summary, Count = v23(p2)
				end
				require(script.Parent.unreadStoreTelemetry).reportRefresh({
					request = Key,
					source = Entry,
					durationMs = (os.clock() - ClockTime) * 1000,
					summary = Summary,
					count = Count,
					failure = Failure
				})
			end
			
			return v22(Key):andThen(function(Result)
				-- upvalues: report (copy)
				report(Result, nil)
				
				return Result
			end, function(p2)
				-- upvalues: report (copy), ClassifyRequestFailureModule (upval), PromiseModule (upval)
				local T = if typeof(p2) == "table" then p2 else {}
				report(nil, ClassifyRequestFailureModule({
					status = "failed",
					errorCode = T.responseCode,
					error = T.errorMessage,
					response = T.response
				}))
				
				return PromiseModule.reject(p2)
			end)
		end else v22
	})
	
	if FFlagBuildExperienceUnreadMetrics then
		GetAccountGenerationFunction = DataResolverModule.getAccountGeneration
	end
	local function v25(Kind)
		-- upvalues: HttpClientModule (upval), p1 (copy), PromiseModule (upval)
		local Entries = {}
		local t = {}
		
		local function page(Cursor)
			-- upvalues: HttpClientModule (upval), p1 (upval), Kind (copy), Entries (copy), t (copy), PromiseModule (upval), page (copy)
			return HttpClientModule.asPromise(p1.unreadList({ limit = 100, kind = Kind, cursor = Cursor })):andThen(function(Result)
				-- upvalues: Entries (upval), t (upval), PromiseModule (upval), page (upval)
				for _, entry in Result.entries do
					table.insert(Entries, entry)
				end
				local NextCursor = Result.nextCursor
				
				if NextCursor == nil then
					return { entries = Entries }
				elseif t[NextCursor] then
					return PromiseModule.reject("Unread list returned a repeated cursor")
				else
					t[NextCursor] = true
					
					return page(NextCursor)
				end
			end)
		end
		
		return page(nil)
	end
	
	local function v26(p2)
		return nil, #p2.entries
	end
	
	local DataResolverModule1 = CreateDataResolverModule({
		supportsMultiGet = false,
		replaceItems = true,
		cache = CreateDataCacheModule(),
		fetchFn = if FFlagBuildExperienceUnreadMetrics then function(Key)
			-- upvalues: GetAccountGenerationFunction (ref), v1 (ref), T1 (copy), T (copy), T2 (copy), v26 (copy), v25 (copy), ClassifyRequestFailureModule (upval), PromiseModule (upval)
			local AccountGeneration = if GetAccountGenerationFunction == nil then nil else GetAccountGenerationFunction(false)
			
			if AccountGeneration ~= v1 then
				v1 = AccountGeneration
				table.clear(T1)
			end
			local Entry = T[Key] or (if T1[Key] then "Read" else "First")
			T[Key] = nil
			T1[Key] = true
			local Entry1 = T2[Key] or 0
			local ClockTime = os.clock()
			
			local function report(p2, Failure)
				-- upvalues: T2 (upval), Key (copy), Entry1 (copy), GetAccountGenerationFunction (upval), AccountGeneration (copy), v26 (upval), Entry (copy), ClockTime (copy)
				if (T2[Key] or 0) ~= Entry1 or GetAccountGenerationFunction ~= nil and GetAccountGenerationFunction(false) ~= AccountGeneration then return end
				local Summary = nil
				local Count = nil
				
				if p2 ~= nil then
					Summary, Count = v26(p2)
				end
				require(script.Parent.unreadStoreTelemetry).reportRefresh({
					request = Key,
					source = Entry,
					durationMs = (os.clock() - ClockTime) * 1000,
					summary = Summary,
					count = Count,
					failure = Failure
				})
			end
			
			return v25(Key):andThen(function(Result)
				-- upvalues: report (copy)
				report(Result, nil)
				
				return Result
			end, function(p2)
				-- upvalues: report (copy), ClassifyRequestFailureModule (upval), PromiseModule (upval)
				local T = if typeof(p2) == "table" then p2 else {}
				report(nil, ClassifyRequestFailureModule({
					status = "failed",
					errorCode = T.responseCode,
					error = T.errorMessage,
					response = T.response
				}))
				
				return PromiseModule.reject(p2)
			end)
		end else v25
	})
	
	local _ = function(p2, UniverseId): boolean
		-- upvalues: DataResolverModule1 (copy)
		local DataResult = DataResolverModule1.getCachedItem(p2).data(false)
		
		if DataResult == nil then
			return false
		end
		for _, entry in DataResult.entries do
			if entry.universeId == UniverseId then
				return true
			end
		end
		return false
	end
	
	return {
		getSummary = function()
			-- upvalues: DataResolverModule (copy)
			return DataResolverModule.getCachedItem("summary")
		end,
		refreshSummary = function(p3)
			-- upvalues: FFlagBuildExperienceUnreadMetrics (upval), T2 (copy), T (copy), DataResolverModule (copy)
			if FFlagBuildExperienceUnreadMetrics then
				T2.summary = (T2.summary or 0) + 1
				local Summary = T.summary
				
				if Summary == nil or Summary == "Other" and p3 ~= nil then
					T.summary = p3 or "Other"
				end
			end
			return DataResolverModule.refetchItem("summary")
		end,
		getAndFetchSummary = function()
			-- upvalues: DataResolverModule (copy)
			return (DataResolverModule.getAndFetchItem("summary"))
		end,
		getAccountGeneration = DataResolverModule.getAccountGeneration,
		getCategory = function(p3)
			-- upvalues: DataResolverModule1 (copy)
			return DataResolverModule1.getCachedItem(p3)
		end,
		refreshCategory = function(Key, p3)
			-- upvalues: FFlagBuildExperienceUnreadMetrics (upval), T2 (copy), T (copy), DataResolverModule1 (copy)
			if FFlagBuildExperienceUnreadMetrics then
				T2[Key] = (T2[Key] or 0) + 1
				local Entry = T[Key]
				
				if Entry == nil or Entry == "Other" and p3 ~= nil then
					T[Key] = p3 or "Other"
				end
			end
			return DataResolverModule1.refetchItem(Key)
		end,
		acknowledge = function(p3)
			-- upvalues: DataResolverModule1 (copy), FFlagBuildExperienceUnreadMetrics (upval), FFlagBuildExperienceUnreadDotPolish (upval), DataResolverModule (copy), FFlagBuildExperienceSuggestedContentRating (upval), UnreadGameDotsModule (upval), p1 (copy), OnTerminalModule (upval), T2 (copy), T (copy), ClassifyRequestFailureModule (upval)
			local UniverseId = p3.universeId
			local DataResult = DataResolverModule1.getCachedItem(p3.kind).data(false)
			local Flag = nil
			
			if DataResult == nil then
				Flag = false
			else
				Flag = false
				
				for _, entry in DataResult.entries do
					if entry.universeId == UniverseId then
						Flag = true
						break
					end
				end
			end
			local Event = if FFlagBuildExperienceUnreadMetrics then p3.event else nil
			local Trigger = if FFlagBuildExperienceUnreadMetrics and FFlagBuildExperienceUnreadDotPolish then p3.trigger else nil
			
			if p3.event ~= nil then
				local DataResult1 = DataResolverModule.getCachedItem("summary").data(false)
				
				if not FFlagBuildExperienceSuggestedContentRating or DataResult1 ~= nil and not UnreadGameDotsModule.hasReasons(DataResult1) then
					p3 = { kind = p3.kind, universeId = p3.universeId }
				end
			end
			local UnreadAckResult = p1.unreadAck(p3)
			OnTerminalModule(UnreadAckResult.state, function(p4)
				-- upvalues: FFlagBuildExperienceSuggestedContentRating (upval), Flag (copy), FFlagBuildExperienceUnreadMetrics (upval), p3 (ref), T2 (upval), T (upval), DataResolverModule1 (upval), DataResolverModule (upval), Event (copy), Trigger (copy)
				if p4.cleared or FFlagBuildExperienceSuggestedContentRating and p4.stillUnread == true or Flag then
					if FFlagBuildExperienceUnreadMetrics then
						local Kind = p3.kind
						T2[Kind] = (T2[Kind] or 0) + 1
						local Entry = T[Kind]
						
						if Entry == nil or Entry == "Other" then
							T[Kind] = "Ack"
						end
						T2.summary = (T2.summary or 0) + 1
						local Summary = T.summary
						
						if Summary == nil or Summary == "Other" then
							T.summary = "Ack"
						end
					end
					DataResolverModule1.refetchItem(p3.kind)
					DataResolverModule.refetchItem("summary")
				end
				if FFlagBuildExperienceUnreadMetrics and (p4.cleared or p4.stillUnread == true) then
					require(script.Parent.unreadStoreTelemetry).reportAck({
						kind = p3.kind,
						universeId = p3.universeId,
						event = Event,
						trigger = Trigger,
						result = if p4.stillUnread == true then "StillUnread" else "Cleared"
					})
				end
			end, if FFlagBuildExperienceUnreadMetrics then function()
				-- upvalues: p3 (ref), Event (copy), Trigger (copy), ClassifyRequestFailureModule (upval), UnreadAckResult (copy)
				require(script.Parent.unreadStoreTelemetry).reportAck({
					result = "Failed",
					kind = p3.kind,
					universeId = p3.universeId,
					event = Event,
					trigger = Trigger,
					failure = ClassifyRequestFailureModule(UnreadAckResult.state(false))
				})
			end else nil)
			
			return UnreadAckResult
		end,
		dispose = function()
			-- upvalues: DataResolverModule (copy), DataResolverModule1 (copy)
			DataResolverModule.dispose()
			DataResolverModule1.dispose()
		end
	}
end