-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 4.7ms ]]

local ServerDrivenUi = script:FindFirstAncestor("ServerDrivenUi")
local Parent = ServerDrivenUi.Parent
local HttpService = game:GetService("HttpService")
local RunService = game:GetService("RunService")
local OmniFeedTypes = require(Parent.DiscoveryTypes).OmniFeedTypes
local _ = require(Parent.LuauPolyfill)
local MakeOmniRecommendationsRequestFunction = require(Parent.GraphQlShared).MakeOmniRecommendationsRequest
local SduiCoreSystemModule = require(Parent.SduiCoreSystem)
local SduiErrors = SduiCoreSystemModule.SduiErrors
local SduiParseHelpers = SduiCoreSystemModule.SduiParseHelpers
local SduiLoadTimer = require(Parent.SduiSharedUtilities).SduiLoadTimer
local SeedHomeOmniSduiV2PayloadModule = require(ServerDrivenUi.Migration.seedHomeOmniSduiV2Payload)
local FStringLuaEnabledSduiTreatmentTypes = require(Parent.SharedFlags).FStringLuaEnabledSduiTreatmentTypes
local T = {}

local function getRefreshRequestKey(p1, p2, p3): string --[[ Line: 39 | Recovered 1 call inlined by the compiler ]]
	return `{p1}:{p2}:{p3}`
end

local function isCurrentRequest(p1, Lowered): boolean --[[ Line: 43 | Recovered 2 calls inlined by the compiler ]]
	-- upvalues: T (copy)
	return T[p1] == Lowered
end

local function getSupportedSduiTreatmentTypes()
	-- upvalues: RunService (copy), FStringLuaEnabledSduiTreatmentTypes (copy)
	local Number: number? = tonumber(string.match(RunService:GetRobloxVersion(), ".(%d+)."))
	local List = {}
	
	for _, Value in ipairs((string.split(FStringLuaEnabledSduiTreatmentTypes, ","))) do
		if Value ~= "" then
			local Match, Match2 = string.match(Value, "(.*):(.*)")
			local Number1: number? = tonumber(Match2)
			
			if Match and Number1 and Number1 <= Number then
				table.insert(List, Match)
			end
		end
	end
	return List
end

local function findSortByTopicId(Sorts, p1)
	for _, Sort in Sorts do
		if typeof(Sort) == "table" and Sort.topicId and tostring(Sort.topicId) == p1 then
			return Sort
		end
	end
	return nil
end

local function hasPageEntryForFeedItemKey(Sduiv, FeedItemKey): boolean
	local PageEntries = Sduiv.pageEntries
	
	if typeof(PageEntries) ~= "table" then
		return false
	end
	for _, PageEntry in PageEntries do
		if PageEntry and typeof(PageEntry) == "table" and PageEntry.pageEntry and PageEntry.pageEntry.identifier == FeedItemKey then
			return true
		end
	end
	return false
end

local function reportValidationError(Callback: (any, any) -> (), p2, p3) --[[ Line: 94 | Recovered 1 call inlined by the compiler ]]
	Callback(p3.errorType, {
		name = "discovery-api/omni-recommendation/sduiv2",
		message = `{p3.message}, topicIds: {p2}`
	})
end

local function reportNetworkError(Callback: (any, any) -> (), p2, p3) --[[ Line: 101 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: SduiErrors (copy), SduiParseHelpers (copy)
	Callback(SduiErrors.SduiErrorType.FailedToFetchPage, {
		name = "discovery-api/omni-recommendation/sduiv2",
		message = `Omni recommendation feed item refresh failed: {SduiParseHelpers.stringifyValue(p3)}, topicIds: {p2}`
	})
end

local function validateResponseBody(ResponseBody, p2, FeedItemKey)
	-- upvalues: SduiErrors (copy), findSortByTopicId (copy), OmniFeedTypes (copy), hasPageEntryForFeedItemKey (copy)
	if ResponseBody == nil or typeof(ResponseBody) ~= "table" then
		return false, {
			message = "No response data from omni recommendation feed item refresh",
			errorType = SduiErrors.SduiErrorType.InvalidFeedInResponse
		}
	elseif ResponseBody.sorts == nil or typeof(ResponseBody.sorts) ~= "table" or #ResponseBody.sorts == 0 then
		return false, {
			message = "No sort data in omni recommendation feed item refresh response",
			errorType = SduiErrors.SduiErrorType.InvalidFeedInResponse
		}
	else
		local SortByTopicId = findSortByTopicId(ResponseBody.sorts, p2)
		
		if SortByTopicId == nil then
			return false, {
				message = "Requested sort not found in omni recommendation feed item refresh response",
				errorType = SduiErrors.SduiErrorType.InvalidFeedInResponse
			}
		elseif SortByTopicId.treatmentType ~= OmniFeedTypes.ServerDrivenUiV2 then
			return false, {
				errorType = SduiErrors.SduiErrorType.InvalidFeedInResponse,
				message = `Requested sort is not SDUI V2 in omni recommendation feed item refresh response: {SortByTopicId.treatmentType}`
			}
		else
			local FeedItemKey1 = if typeof(SortByTopicId) == "table" then SortByTopicId.feedItemKey else nil
			
			if typeof(FeedItemKey1) ~= "string" or FeedItemKey1 == "" then
				return false, {
					message = "Missing feedItemKey in omni recommendation feed item refresh response",
					errorType = SduiErrors.SduiErrorType.InvalidFeedInResponse
				}
			elseif FeedItemKey1 ~= FeedItemKey then
				return false, {
					errorType = SduiErrors.SduiErrorType.InvalidFeedInResponse,
					message = `Wrong feedItemKey in omni recommendation feed item refresh response: {FeedItemKey1}`
				}
			elseif ResponseBody.sduiv2 == nil or typeof(ResponseBody.sduiv2) ~= "table" then
				return false, {
					message = "No sduiv2 field in omni recommendation feed item refresh response",
					errorType = SduiErrors.SduiErrorType.NilSduiTreeInResponse
				}
			elseif hasPageEntryForFeedItemKey(ResponseBody.sduiv2, FeedItemKey) then
				return true, nil
			else
				return false, {
					message = "Requested feed item not found in sduiv2 page entries",
					errorType = SduiErrors.SduiErrorType.InvalidFeedInResponse
				}
			end
		end
	end
end

return function(p2, p3, p4, p5, p6, Callback, p7)
	-- upvalues: SduiLoadTimer (copy), OmniFeedTypes (copy), getSupportedSduiTreatmentTypes (copy), HttpService (copy), T (copy), MakeOmniRecommendationsRequestFunction (copy), validateResponseBody (copy), SeedHomeOmniSduiV2PayloadModule (copy), SduiErrors (copy), SduiParseHelpers (copy), getRefreshRequestKey (copy), reportValidationError (copy), reportNetworkError (copy), isCurrentRequest (copy)
	local LoadTimer = p7.loadTimer or SduiLoadTimer.createLoadTimer(p3)
	LoadTimer.start("feed-item-refresh")
	local List = {}
	
	for _, OmniFeedType in pairs(OmniFeedTypes) do
		table.insert(List, OmniFeedType)
	end
	local v1 = nil
	local Success, Result = pcall(getSupportedSduiTreatmentTypes)
	
	if Success then
		v1 = Result
	end
	local RefreshRequestKey: string = getRefreshRequestKey(p3, p4, p5)
	local Lowered = HttpService:GenerateGUID(false):lower()
	T[RefreshRequestKey] = Lowered
	
	return MakeOmniRecommendationsRequestFunction(p2, p3, HttpService:GenerateGUID(false):lower(), nil, List, p6, { p4 }, v1, p7.contextFeatures):andThen(function(Result)
		-- upvalues: RefreshRequestKey (copy), Lowered (copy), T (upval), validateResponseBody (upval), p4 (copy), p5 (copy), Callback (copy), SeedHomeOmniSduiV2PayloadModule (upval), p3 (copy), LoadTimer (copy), SduiErrors (upval), reportValidationError (upval)
		if T[RefreshRequestKey] ~= Lowered then return end
		local ResponseBody = if typeof(Result) == "table" then Result.responseBody else nil
		local ValidateResponseBodyResult, ValidateResponseBodyResult2 = validateResponseBody(ResponseBody, p4, p5)
		
		if not ValidateResponseBodyResult then
			assert(ValidateResponseBodyResult2, "Validation error should exist when response is invalid")
			reportValidationError(Callback, p4, ValidateResponseBodyResult2)
			
			return
		end
		local Success, Result1 = pcall(function()
			-- upvalues: SeedHomeOmniSduiV2PayloadModule (upval), ResponseBody (copy), p3 (upval), LoadTimer (upval)
			SeedHomeOmniSduiV2PayloadModule(ResponseBody.sduiv2, p3, LoadTimer)
		end)
		
		if not Success then
			Callback(SduiErrors.SduiErrorType.ErrorStoringOmniData, {
				name = "discovery-api/omni-recommendation/sduiv2",
				message = `Error seeding omni recommendation feed item: {Result1}, topicIds: {p4}`
			})
		end
	end):catch(function(Err)
		-- upvalues: RefreshRequestKey (copy), Lowered (copy), T (upval), Callback (copy), p4 (copy), SduiErrors (upval), SduiParseHelpers (upval), reportNetworkError (upval), isCurrentRequest (upval)
		if isCurrentRequest(RefreshRequestKey, Lowered) then
			reportNetworkError(Callback, p4, Err)
		end
	end):finally(function()
		-- upvalues: RefreshRequestKey (copy), Lowered (copy), T (upval), LoadTimer (copy), isCurrentRequest (upval)
		if isCurrentRequest(RefreshRequestKey, Lowered) then
			LoadTimer.logRefreshComplete()
			T[RefreshRequestKey] = nil
		end
	end)
end