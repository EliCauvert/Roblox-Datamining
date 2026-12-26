-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.2ms ]]

local Home = script:FindFirstAncestor("Home")
local Parent = Home.Parent
local SduiCoreSystemModule = require(Parent.SduiCoreSystem)
local SduiSharedUtilitiesModule = require(Parent.SduiSharedUtilities)
local SduiRequestConcurrencyPolicy = SduiSharedUtilitiesModule.SduiRequestConcurrencyPolicy
local GetSduiApiStoreFunction = SduiSharedUtilitiesModule.getSduiApiStore
local HomeConstantsModule = require(Home.HomeConstants)
local FFlagSduiRefreshFeedItemIsOmissionExpected = require(Parent.SharedFlags).FFlagSduiRefreshFeedItemIsOmissionExpected
local RequestIds = {}
local RequestId = 0

local function getMountedInputData()
	-- upvalues: GetSduiApiStoreFunction (copy), HomeConstantsModule (copy)
	return GetSduiApiStoreFunction().getInputData(HomeConstantsModule.ConfigKey, HomeConstantsModule.ContentIdentifier)
end

local function isTargetMounted(FeedItemKey): boolean --[[ Line: 40 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: GetSduiApiStoreFunction (copy), HomeConstantsModule (copy)
	local InputData = GetSduiApiStoreFunction().getInputData(HomeConstantsModule.ConfigKey, HomeConstantsModule.ContentIdentifier)
	
	return typeof(InputData) == "table" and typeof(InputData.entry_map) == "table" and InputData.entry_map[FeedItemKey] ~= nil
end

local Module = {
	isCurrent = function(p1): boolean
		-- upvalues: GetSduiApiStoreFunction (copy), RequestIds (copy), HomeConstantsModule (copy), isTargetMounted (copy)
		local SduiApiStore = GetSduiApiStoreFunction()
		local Flag = false
		
		if RequestIds[p1.options.feedItemKey] == p1.requestId then
			Flag = false
			
			if SduiApiStore.getDataUpdatedTimestamp(HomeConstantsModule.ConfigKey, false, HomeConstantsModule.FeedEntryCacheKey) == p1.capturedTimestamp then
				local FeedItemKey = p1.options.feedItemKey
				Flag = isTargetMounted(FeedItemKey)
			end
		end
		return Flag
	end,
	register = function(Options)
		-- upvalues: GetSduiApiStoreFunction (copy), HomeConstantsModule (copy), RequestId (ref), RequestIds (copy)
		local DataUpdatedTimestamp = GetSduiApiStoreFunction().getDataUpdatedTimestamp(HomeConstantsModule.ConfigKey, false, HomeConstantsModule.FeedEntryCacheKey)
		
		if DataUpdatedTimestamp ~= nil then
			local FeedItemKey = Options.feedItemKey
			local InputData = GetSduiApiStoreFunction().getInputData(HomeConstantsModule.ConfigKey, HomeConstantsModule.ContentIdentifier)
			
			if typeof(InputData) == "table" and (typeof(InputData.entry_map) == "table" and InputData.entry_map[FeedItemKey] ~= nil) then
				RequestId += 1
				RequestIds[Options.feedItemKey] = RequestId
				
				return {
					foundTarget = false,
					options = Options,
					requestId = RequestId,
					capturedTimestamp = DataUpdatedTimestamp
				}
			end
		end
		return nil
	end
}

function Module.applyToRequestConfig(p1, p2)
	-- upvalues: HomeConstantsModule (copy), SduiRequestConcurrencyPolicy (copy), Module (copy)
	p1.concurrencyKey = `{HomeConstantsModule.ConfigKey}_{p2.options.feedItemKey}`
	p1.concurrencyPolicy = SduiRequestConcurrencyPolicy.LatestWins
	
	function p1.isResponseCurrent()
		-- upvalues: Module (upval), p2 (copy)
		return Module.isCurrent(p2)
	end
	
	p1.enableInputDataMerge = true
	p1.cacheSingleEntryWithIdentifier = true
	
	function p1.mergeStrategy(Entry)
		-- upvalues: p2 (copy)
		if #Entry == 1 then
			return if Entry[1] == "entry_map" then nil elseif Entry[1] == "content_pools" then "merge" else "preserve"
		elseif #Entry ~= 2 or Entry[1] ~= "entry_map" then
			return nil
		elseif Entry[2] == p2.options.feedItemKey then
			p2.foundTarget = true
			
			return "replace"
		else
			return "preserve"
		end
	end
end

local function reportError(p1, FailedToFetchPage, StringifyValueResult) --[[ Line: 97 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: HomeConstantsModule (copy)
	p1.options.reportError(FailedToFetchPage, {
		name = HomeConstantsModule.ApiName,
		message = `{StringifyValueResult}, topicIds: {p1.options.topicId}`
	})
end

function Module.resolve(Promise, p1)
	-- upvalues: Module (copy), FFlagSduiRefreshFeedItemIsOmissionExpected (copy), SduiCoreSystemModule (copy), HomeConstantsModule (copy), reportError (copy)
	return Promise:andThen(function(): boolean
		-- upvalues: Module (upval), p1 (copy), FFlagSduiRefreshFeedItemIsOmissionExpected (upval), SduiCoreSystemModule (upval), HomeConstantsModule (upval)
		if not Module.isCurrent(p1) then
			return false
		end
		if p1.foundTarget then
			return true
		end
		if not FFlagSduiRefreshFeedItemIsOmissionExpected or not p1.options.isOmissionExpected then
			p1.options.reportError(SduiCoreSystemModule.SduiErrors.SduiErrorType.InvalidFeedInResponse, {
				name = HomeConstantsModule.ApiName,
				message = `Focused response omitted target, topicIds: {p1.options.topicId}`
			})
		end
		return false
	end, function(p2): boolean
		-- upvalues: Module (upval), p1 (copy), SduiCoreSystemModule (upval), HomeConstantsModule (upval), reportError (upval)
		if Module.isCurrent(p1) then
			reportError(p1, SduiCoreSystemModule.SduiErrors.SduiErrorType.FailedToFetchPage, SduiCoreSystemModule.SduiParseHelpers.stringifyValue(p2))
		end
		return false
	end)
end

return Module