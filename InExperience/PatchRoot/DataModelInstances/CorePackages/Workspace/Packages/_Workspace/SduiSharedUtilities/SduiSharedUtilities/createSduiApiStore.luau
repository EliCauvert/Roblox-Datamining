-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 29.5ms ]]

local SduiSharedUtilities = script:FindFirstAncestor("SduiSharedUtilities")
local Parent = SduiSharedUtilities.Parent
local CryoModule = require(Parent.Cryo)
local SignalsModule = require(Parent.Signals)
local SduiCoreSystemModule = require(Parent.SduiCoreSystem)
local SduiErrors = SduiCoreSystemModule.SduiErrors
local SduiLogger = SduiCoreSystemModule.SduiLogger
local SduiParseHelpers = SduiCoreSystemModule.SduiParseHelpers
local PromiseModule = require(Parent.Promise)
local _ = require(Parent.HttpClient)
local DataHydrationModule = require(Parent.DataHydration)
local CreateDataCacheFunction = DataHydrationModule.createDataCache
local CreateDataResolverFunction = DataHydrationModule.createDataResolver
local GetLocalPlayerUserIdFunction = DataHydrationModule.DataHydrationUtils.getLocalPlayerUserId
local SduiIntegrationTypesModule = require(SduiSharedUtilities.SduiIntegrationTypes)
local SduiRequestConcurrencyPolicy = SduiIntegrationTypesModule.SduiRequestConcurrencyPolicy
local SduiRequestStatus = SduiIntegrationTypesModule.SduiRequestStatus
local _ = require(SduiSharedUtilities.SduiLoadTimer)
local SduiProtobufResponseHelpersModule = require(SduiSharedUtilities.SduiProtobufResponseHelpers)
local MakeProtoResponseDecoderFunction = SduiProtobufResponseHelpersModule.makeProtoResponseDecoder
local MakeProtobufJsonResponseDecoderFunction = SduiProtobufResponseHelpersModule.makeProtobufJsonResponseDecoder
local SduiResponseType = SduiIntegrationTypesModule.SduiResponseType
local HandleSduiApiResponseModule = require(SduiSharedUtilities.handleSduiApiResponse)
local SduiPageAnalyticsModule = require(SduiSharedUtilities.SduiPageAnalytics)
local SduiApiStorePostConfigModule = require(SduiSharedUtilities.SduiApiStorePostConfig)
local _ = require(SduiSharedUtilities.SduiApiRequestConfig)
local CreateSduiStreamingResponseHandlerModule = require(SduiSharedUtilities.createSduiStreamingResponseHandler)
local SduiRetryPolicyModule = require(SduiSharedUtilities.SduiRetryPolicy)
local SendSduiHttpRequestModule = require(SduiSharedUtilities.sendSduiHttpRequest)
local FFlagSduiAllowNoConfigsBuilt = require(Parent.SharedFlags).FFlagSduiAllowNoConfigsBuilt
local FFlagSduiAlwaysCacheWithIdentifier = require(Parent.SharedFlags).FFlagSduiAlwaysCacheWithIdentifier
local FFlagSduiDismissPromptAction = require(Parent.SharedFlags).FFlagSduiDismissPromptAction
local FFlagPromptsEdpOpenReplaceOnFetch = require(Parent.SharedFlags).FFlagPromptsEdpOpenReplaceOnFetch
local FFlagSduiApiStoreUpdateInputData = require(Parent.SharedFlags).FFlagSduiApiStoreUpdateInputData
local FFlagSduiRequestCountersModule = require(SduiSharedUtilities.Flags.FFlagSduiRequestCounters)
local FFlagSduiFreshInputDataSignalOnRebuild = require(Parent.SharedFlags).FFlagSduiFreshInputDataSignalOnRebuild
local FFlagLuaAppEnableSduiHomePage = require(Parent.SharedFlags).FFlagLuaAppEnableSduiHomePage
local FFlagSduiStreamingRefreshReplacesInputData = require(Parent.SharedFlags).FFlagSduiStreamingRefreshReplacesInputData
local FFlagLuaAppSduiSearchAutocomplete = require(Parent.SharedFlags).FFlagLuaAppSduiSearchAutocomplete
local FFlagLuaAppEnableSduiApiStoreInFlightFix = require(Parent.SharedFlags).FFlagLuaAppEnableSduiApiStoreInFlightFix
local FFlagDataHydrationAccountReset = require(Parent.SharedFlags).FFlagDataHydrationAccountReset
local FFlagHomePageRefetchOnDataHydrationAccountReset = require(Parent.SharedFlags).FFlagHomePageRefetchOnDataHydrationAccountReset
local FFlagSduiReleaseSearchResultsPageState = require(Parent.SharedFlags).FFlagSduiReleaseSearchResultsPageState
local SduiPageRequestPriority = game:DefineFastInt("SduiPageRequestPriority", 1)
local ResolveSduiCacheEntryModule = require(SduiSharedUtilities.resolveSduiCacheEntry)
local AccumulateSduiCacheSubEntriesModule = require(SduiSharedUtilities.accumulateSduiCacheSubEntries)

local function shouldApplyResponse(RequestConfig, Callback) --[[ Line: 62 | Recovered 4 calls inlined by the compiler ]]
	return if Callback == nil then RequestConfig.isResponseCurrent == nil or RequestConfig.isResponseCurrent() else Callback() and (RequestConfig.isResponseCurrent == nil or RequestConfig.isResponseCurrent())
end

local function checkAndReportStaleResponse(p1, RequestConfig, p2): boolean --[[ Line: 67 | Recovered 3 calls inlined by the compiler ]]
	-- upvalues: SduiPageAnalyticsModule (copy)
	if p1.isCurrentRequest(RequestConfig.accountPlayerId, RequestConfig.accountGeneration) then
		return false
	else
		SduiPageAnalyticsModule.sendStaleResponseDiscarded(RequestConfig.surfaceKey, if RequestConfig.enableStreaming then "streaming" else "buffered", p2)
		
		return true
	end
end

local function getSduiRequestEndpointForCounters(Text: string): string
	if Text == nil or Text == "" then
		return "unknown"
	end
	local Match: string? = string.match(string.gsub(Text, "^%a[%w+.%-]*://", ""), "^[^?#]*")
	
	if Match == nil or Match == "" then
		return "unknown"
	end
	local Match1, Match2 = string.match(Match, "^([^/]*)(.*)$")
	local List = {}
	
	for i in string.gmatch(Match2, "[^/]+") do
		table.insert(List, if string.match(i, "^%d+$") == nil then i else "{id}")
	end
	return `{Match1}/{table.concat(List, "/")}`
end

return function(p1)
	-- upvalues: CreateDataCacheFunction (copy), FFlagDataHydrationAccountReset (copy), FFlagLuaAppEnableSduiHomePage (copy), FFlagSduiReleaseSearchResultsPageState (copy), SignalsModule (copy), PromiseModule (copy), FFlagSduiRequestCountersModule (copy), getSduiRequestEndpointForCounters (copy), SduiResponseType (copy), MakeProtobufJsonResponseDecoderFunction (copy), MakeProtoResponseDecoderFunction (copy), FFlagSduiStreamingRefreshReplacesInputData (copy), HandleSduiApiResponseModule (copy), SduiProtobufResponseHelpersModule (copy), FFlagSduiFreshInputDataSignalOnRebuild (copy), FFlagSduiAllowNoConfigsBuilt (copy), SduiLogger (copy), SduiErrors (copy), SduiParseHelpers (copy), SduiRequestStatus (copy), CreateSduiStreamingResponseHandlerModule (copy), FFlagHomePageRefetchOnDataHydrationAccountReset (copy), SduiPageAnalyticsModule (copy), FFlagLuaAppSduiSearchAutocomplete (copy), AccumulateSduiCacheSubEntriesModule (copy), FFlagLuaAppEnableSduiApiStoreInFlightFix (copy), FFlagPromptsEdpOpenReplaceOnFetch (copy), CryoModule (copy), SduiApiStorePostConfigModule (copy), SduiRetryPolicyModule (copy), SduiPageRequestPriority (copy), SendSduiHttpRequestModule (copy), CreateDataResolverFunction (copy), SduiRequestConcurrencyPolicy (copy), GetLocalPlayerUserIdFunction (copy), ResolveSduiCacheEntryModule (copy), FFlagSduiAlwaysCacheWithIdentifier (copy), FFlagSduiDismissPromptAction (copy), FFlagSduiApiStoreUpdateInputData (copy), checkAndReportStaleResponse (copy), shouldApplyResponse (copy)
	local DataCache = CreateDataCacheFunction(nil, nil, if FFlagDataHydrationAccountReset then { observeLocalUser = false } else nil)
	local RequestConfigs = {}
	local T = if FFlagLuaAppEnableSduiHomePage then {} else nil
	local T1 = {}
	local T2 = {}
	
	local function completeActiveRequest(Key, p2, p3, p4, Enabled)
		-- upvalues: T2 (ref), RequestConfigs (ref)
		local Entry = T2[Key]
		
		if Entry then
			T2[Key] = nil
			
			if p2 then
				Entry.resolve(p3)
			else
				Entry.reject(p3)
			end
		end
		if p2 and Enabled ~= false then
			local RequestConfig = RequestConfigs[Key]
			
			if RequestConfig and RequestConfig.onSuccess then
				RequestConfig.onSuccess(p3, p4)
			end
		end
	end
	
	local function isInFlight(p2): boolean
		-- upvalues: T2 (ref), FFlagSduiReleaseSearchResultsPageState (upval), T1 (ref)
		if T2[p2] ~= nil then
			return true
		elseif FFlagSduiReleaseSearchResultsPageState then
			local Entry = T1[p2]
			
			return Entry ~= nil and not Entry.released
		else
			return T1[p2] == true
		end
	end
	
	local T3 = {}
	local v1 = nil
	
	local function getInputDataSignals(Key) --[[ Line: 173 | Recovered 1 call inlined by the compiler ]]
		-- upvalues: T3 (ref), SignalsModule (upval)
		local Entry = T3[Key]
		
		if Entry == nil then
			local Signal, Signal2 = SignalsModule.createSignal(nil)
			Entry = { get = Signal, set = Signal2 }
			T3[Key] = Entry
		end
		return Entry
	end
	
	local T4 = if FFlagSduiReleaseSearchResultsPageState then {} else nil
	
	local function registerInputDataSignalKey(Key, Key1) --[[ Line: 192 | Recovered 1 call inlined by the compiler ]]
		-- upvalues: T4 (ref)
		local T = T4
		
		if T == nil then return end
		local Entry = T[Key]
		
		if Entry == nil then
			Entry = {}
			T[Key] = Entry
		end
		Entry[Key1] = true
	end
	
	local function createGetInputDataSignalsForRequest(p2)
		-- upvalues: FFlagSduiReleaseSearchResultsPageState (upval), T4 (ref), T3 (ref), SignalsModule (upval), getInputDataSignals (copy)
		return function(Key)
			-- upvalues: FFlagSduiReleaseSearchResultsPageState (upval), p2 (copy), T4 (upval), T3 (upval), SignalsModule (upval), getInputDataSignals (upval)
			if FFlagSduiReleaseSearchResultsPageState then
				local v2 = T4
				
				if v2 ~= nil then
					local v3 = v2[p2]
					
					if v3 == nil then
						v3 = {}
						v2[p2] = v3
					end
					v3[Key] = true
				end
			end
			return getInputDataSignals(Key)
		end
	end
	
	local T5 = {}
	
	local function getInputDataSignalsGeneration(Key) --[[ Line: 223 | Recovered 4 calls inlined by the compiler ]]
		-- upvalues: T5 (copy), SignalsModule (upval)
		local Entry = T5[Key]
		
		if Entry == nil then
			local Signal, Signal2 = SignalsModule.createSignal(0)
			Entry = { get = Signal, set = Signal2 }
			T5[Key] = Entry
		end
		return Entry
	end
	
	local function bumpInputDataSignalsGeneration(Key) --[[ Line: 236 | Recovered 2 calls inlined by the compiler ]]
		-- upvalues: T5 (copy), SignalsModule (upval), getInputDataSignalsGeneration (copy)
		getInputDataSignalsGeneration(Key).set(function(A: number): number
			return A + 1
		end)
	end
	
	local function setInputDataSignals(Key, Key1, p2)
		-- upvalues: T3 (ref), FFlagSduiReleaseSearchResultsPageState (upval), T4 (ref), T5 (copy), SignalsModule (upval), registerInputDataSignalKey (copy), getInputDataSignalsGeneration (copy), bumpInputDataSignalsGeneration (copy)
		T3[Key1] = p2
		
		if FFlagSduiReleaseSearchResultsPageState then
			registerInputDataSignalKey(Key, Key1)
		end
		bumpInputDataSignalsGeneration(Key1)
		if Key1 ~= Key then
			bumpInputDataSignalsGeneration(Key)
		end
	end
	
	local SeedFromDecodedResponse = nil
	
	local function fetchFunction(ConfigKey, CachedItem, p2, p3)
		-- upvalues: FFlagLuaAppEnableSduiHomePage (upval), RequestConfigs (ref), PromiseModule (upval), FFlagSduiReleaseSearchResultsPageState (upval), T1 (ref), completeActiveRequest (copy), FFlagSduiRequestCountersModule (upval), getSduiRequestEndpointForCounters (upval), SduiResponseType (upval), MakeProtobufJsonResponseDecoderFunction (upval), MakeProtoResponseDecoderFunction (upval), FFlagSduiStreamingRefreshReplacesInputData (upval), HandleSduiApiResponseModule (upval), SduiProtobufResponseHelpersModule (upval), T4 (ref), T3 (ref), SignalsModule (upval), getInputDataSignals (copy), FFlagSduiFreshInputDataSignalOnRebuild (upval), setInputDataSignals (copy), FFlagSduiAllowNoConfigsBuilt (upval), SduiLogger (upval), SduiErrors (upval), SduiParseHelpers (upval), SeedFromDecodedResponse (ref), SduiRequestStatus (upval), CreateSduiStreamingResponseHandlerModule (upval), FFlagHomePageRefetchOnDataHydrationAccountReset (upval), v1 (ref), SduiPageAnalyticsModule (upval), FFlagLuaAppSduiSearchAutocomplete (upval), AccumulateSduiCacheSubEntriesModule (upval), DataCache (copy), FFlagLuaAppEnableSduiApiStoreInFlightFix (upval), T2 (ref), FFlagPromptsEdpOpenReplaceOnFetch (upval), CryoModule (upval), SduiApiStorePostConfigModule (upval), SduiRetryPolicyModule (upval), p1 (copy), SduiPageRequestPriority (upval), SendSduiHttpRequestModule (upval), checkAndReportStaleResponse (upval), shouldApplyResponse (upval)
		local Enabled: boolean = FFlagLuaAppEnableSduiHomePage and p2 ~= nil
		local RequestConfig = if FFlagLuaAppEnableSduiHomePage and Enabled then p2 else RequestConfigs[ConfigKey]
		
		if not RequestConfig then
			return PromiseModule.reject("No request config for key", ConfigKey)
		end
		local v2 = nil
		
		if FFlagSduiReleaseSearchResultsPageState and not Enabled then
			v2 = { released = false }
			T1[ConfigKey] = v2
		end
		local CompleteActiveRequest = if FFlagLuaAppEnableSduiHomePage and Enabled then function(_, p4, p5, p6)
			-- upvalues: RequestConfig (copy)
			if p4 and RequestConfig.onSuccess then
				RequestConfig.onSuccess(p5, p6)
			end
		end else completeActiveRequest
		local Url = RequestConfig.url
		local SduiRequestEndpointForCounters = if FFlagSduiRequestCountersModule then getSduiRequestEndpointForCounters(Url) else ""
		local LoadTimer = RequestConfig.loadTimer
		LoadTimer.logUiRequestSent()
		local IsResponseTypeMatch = RequestConfig.responseType == SduiResponseType.ProtobufJson
		local PostConfig = RequestConfig.postConfig
		local Post: string = if PostConfig then "POST" else "GET"
		local EnableStreaming = RequestConfig.enableStreaming
		local ProtobufJsonResponseDecoder = if IsResponseTypeMatch then MakeProtobufJsonResponseDecoderFunction(RequestConfig.apiProto) else MakeProtoResponseDecoderFunction(RequestConfig.apiProto)
		local EnableInputDataMerge = if FFlagSduiStreamingRefreshReplacesInputData then RequestConfig.enableInputDataMerge else nil
		
		local function processSduiResponse(Response)
			-- upvalues: RequestConfig (copy), CachedItem (copy), FFlagLuaAppEnableSduiHomePage (upval), FFlagSduiStreamingRefreshReplacesInputData (upval), EnableInputDataMerge (ref), EnableStreaming (copy), HandleSduiApiResponseModule (upval), LoadTimer (copy), ProtobufJsonResponseDecoder (copy), SduiProtobufResponseHelpersModule (upval), FFlagSduiReleaseSearchResultsPageState (upval), ConfigKey (copy), T4 (upval), T3 (upval), SignalsModule (upval), getInputDataSignals (upval), FFlagSduiFreshInputDataSignalOnRebuild (upval), setInputDataSignals (upval), FFlagSduiAllowNoConfigsBuilt (upval)
			local HandleSduiApiResponseModuleResult, HandleSduiApiResponseModuleResult2 = HandleSduiApiResponseModule({
				response = Response,
				loadTimer = LoadTimer,
				surfaceKey = RequestConfig.surfaceKey,
				configCacheKey = RequestConfig.configKey,
				decodeResponse = ProtobufJsonResponseDecoder,
				parseHydrationDataFromResponse = SduiProtobufResponseHelpersModule.parseHydrationDataFromResponse,
				parseTemplateEntriesFromResponse = RequestConfig.parseTemplateEntriesFromResponse or SduiProtobufResponseHelpersModule.parseTemplateEntriesFromResponse,
				parsePageEntriesFromResponse = RequestConfig.parsePageEntriesFromResponse or SduiProtobufResponseHelpersModule.parsePageEntriesFromResponse,
				parseLocalizedLiteralsFromResponse = RequestConfig.parseLocalizedLiteralsFromResponse or SduiProtobufResponseHelpersModule.parseLocalizedLiteralsFromResponse,
				getInputDataSignalsForRequest = if FFlagSduiReleaseSearchResultsPageState then function(Key)
					-- upvalues: FFlagSduiReleaseSearchResultsPageState (upval), ConfigKey (copy), T4 (upval), T3 (upval), SignalsModule (upval)
					if FFlagSduiReleaseSearchResultsPageState then
						local v3 = T4
						
						if v3 ~= nil then
							local v4 = v3[ConfigKey]
							
							if v4 == nil then
								v4 = {}
								v3[ConfigKey] = v4
							end
							v4[Key] = true
						end
					end
					return getInputDataSignals(Key)
				end else getInputDataSignals,
				setInputDataSignalsForRequest = if FFlagSduiFreshInputDataSignalOnRebuild then setInputDataSignals else nil,
				enableStreamingMerge = EnableStreaming,
				enableInputDataMerge = if FFlagLuaAppEnableSduiHomePage or FFlagSduiStreamingRefreshReplacesInputData then if EnableInputDataMerge == nil then EnableStreaming or (RequestConfig.enableInputDataMerge or nil) else EnableInputDataMerge else nil,
				paginateResponse = RequestConfig.isPaginated and CachedItem.data(false) ~= nil,
				buildNextPageUrl = RequestConfig.buildNextPageUrl,
				buildNextPagePostBody = RequestConfig.buildNextPagePostBody,
				allowNoConfigsBuilt = if FFlagSduiAllowNoConfigsBuilt then RequestConfig.allowNoConfigsBuilt else nil,
				mergeStrategy = RequestConfig.mergeStrategy,
				cacheSingleEntryWithIdentifier = if FFlagLuaAppEnableSduiHomePage then RequestConfig.cacheSingleEntryWithIdentifier else nil,
				enableTemplateCache = RequestConfig.enableTemplateCache
			})
			
			if FFlagSduiStreamingRefreshReplacesInputData then
				EnableInputDataMerge = nil
			end
			return HandleSduiApiResponseModuleResult, HandleSduiApiResponseModuleResult2
		end
		
		local function v99(p4)
			-- upvalues: RequestConfig (copy), CachedItem (copy), SduiLogger (upval), SduiErrors (upval), SduiParseHelpers (upval), SeedFromDecodedResponse (upval), ConfigKey (copy), LoadTimer (copy), SduiRequestStatus (upval)
			local RecoverFromError = RequestConfig.recoverFromError
			
			if RecoverFromError == nil then
				return nil
			end
			local DataResult = CachedItem.data(false)
			
			if type(DataResult) == "table" and next(DataResult) ~= nil then
				return DataResult
			end
			local function reportUnusable(RecoveryName) --[[ Line: 381 | Recovered 3 calls inlined by the compiler ]]
				-- upvalues: SduiLogger (upval), SduiErrors (upval), RequestConfig (upval)
				SduiLogger.reportError(SduiErrors.SduiErrorType.FailedToApplyFallbackResponse, { message = RecoveryName, name = RequestConfig.surfaceKey }, RequestConfig.surfaceKey)
			end
			
			local Success, Result = pcall(RecoverFromError.getDecodedResponse, p4)
			
			if not Success then
				reportUnusable(`recovery errored: {SduiParseHelpers.stringifyValue(Result)}`)
				
				return nil
			end
			if Result == nil then
				return nil
			end
			local Success1, Result1 = pcall(SeedFromDecodedResponse, {
				surfaceKey = RequestConfig.surfaceKey,
				configKey = ConfigKey,
				decodedResponse = Result,
				loadTimer = LoadTimer,
				apiProto = RequestConfig.apiProto,
				requestConfig = RequestConfig
			})
			
			if not Success1 then
				reportUnusable(`recovery errored: {SduiParseHelpers.stringifyValue(Result1)}`)
				
				return nil
			end
			local DataResult1 = CachedItem.data(false)
			
			if type(DataResult1) ~= "table" or next(DataResult1) == nil then
				reportUnusable("recovery built no configs")
				
				return nil
			end
			LoadTimer.updateRequestStatus(SduiRequestStatus.LoadedFromCache)
			
			if RecoverFromError.onApplied ~= nil then
				RecoverFromError.onApplied()
			end
			return DataResult1
		end
		
		local v3 = nil
		local SduiStreamingResponseHandlerModule = if EnableStreaming then CreateSduiStreamingResponseHandlerModule({
			configKey = ConfigKey,
			loadTimer = LoadTimer,
			processFrame = function(p4)
				-- upvalues: FFlagSduiReleaseSearchResultsPageState (upval), v2 (ref), FFlagHomePageRefetchOnDataHydrationAccountReset (upval), v1 (upval), RequestConfig (copy), SduiPageAnalyticsModule (upval), CachedItem (copy), FFlagLuaAppEnableSduiHomePage (upval), FFlagLuaAppSduiSearchAutocomplete (upval), p3 (copy), processSduiResponse (copy), v3 (ref), AccumulateSduiCacheSubEntriesModule (upval), DataCache (upval), ConfigKey (copy), checkAndReportStaleResponse (upval), shouldApplyResponse (upval)
				if FFlagSduiReleaseSearchResultsPageState and v2 and v2.released then
					return true, nil
				end
				if FFlagHomePageRefetchOnDataHydrationAccountReset then
					local StreamFrame: boolean = checkAndReportStaleResponse(v1, RequestConfig, "streamFrame")
					if StreamFrame then
						return true, CachedItem.data(false)
					end
				end
				if (FFlagLuaAppEnableSduiHomePage or FFlagLuaAppSduiSearchAutocomplete) and not shouldApplyResponse(RequestConfig, p3) then
					return true, CachedItem.data(false)
				end
				local Success, Result, Result3 = pcall(processSduiResponse, {
					statusCode = 200,
					responseBody = buffer.fromstring(p4),
					stats = {}
				})
				
				if Success then
					v3 = Result3
					local AccumulateSduiCacheSubEntriesModuleResult = AccumulateSduiCacheSubEntriesModule(Result, CachedItem.data(false))
					DataCache.updateItems({ [ConfigKey] = AccumulateSduiCacheSubEntriesModuleResult })
					
					return true, AccumulateSduiCacheSubEntriesModuleResult
				else
					return false, Result
				end
			end
		}) else nil
		
		local function createRequestPromise(Callback)
			-- upvalues: PromiseModule (upval), FFlagSduiRequestCountersModule (upval), SduiPageAnalyticsModule (upval), RequestConfig (copy), SduiRequestEndpointForCounters (copy), v99 (copy), FFlagLuaAppEnableSduiHomePage (upval), CompleteActiveRequest (ref), completeActiveRequest (upval), ConfigKey (copy), FFlagHomePageRefetchOnDataHydrationAccountReset (upval), v1 (upval), FFlagSduiReleaseSearchResultsPageState (upval), v2 (ref), LoadTimer (copy), Enabled (copy), T1 (upval), SduiRequestStatus (upval), FFlagLuaAppSduiSearchAutocomplete (upval), p3 (copy), FFlagLuaAppEnableSduiApiStoreInFlightFix (upval), T2 (upval), SduiStreamingResponseHandlerModule (copy), v3 (ref), SduiParseHelpers (upval), SduiLogger (upval), SduiErrors (upval), processSduiResponse (copy), Url (copy), CachedItem (copy), FFlagPromptsEdpOpenReplaceOnFetch (upval), CryoModule (upval), checkAndReportStaleResponse (upval), shouldApplyResponse (upval)
			return PromiseModule.new(function(Callback7: (any) -> any, Callback4: (any) -> any, Callback1: (any) -> ())
				-- upvalues: FFlagSduiRequestCountersModule (upval), SduiPageAnalyticsModule (upval), RequestConfig (upval), SduiRequestEndpointForCounters (upval), v99 (upval), FFlagLuaAppEnableSduiHomePage (upval), CompleteActiveRequest (upval), completeActiveRequest (upval), ConfigKey (upval), Callback (copy), FFlagHomePageRefetchOnDataHydrationAccountReset (upval), v1 (upval), FFlagSduiReleaseSearchResultsPageState (upval), v2 (upval), LoadTimer (upval), Enabled (upval), T1 (upval), SduiRequestStatus (upval), FFlagLuaAppSduiSearchAutocomplete (upval), p3 (upval), FFlagLuaAppEnableSduiApiStoreInFlightFix (upval), T2 (upval), SduiStreamingResponseHandlerModule (upval), v3 (upval), SduiParseHelpers (upval), SduiLogger (upval), SduiErrors (upval), processSduiResponse (upval), Url (upval), CachedItem (upval), FFlagPromptsEdpOpenReplaceOnFetch (upval), CryoModule (upval), checkAndReportStaleResponse (upval), shouldApplyResponse (upval)
				local Callback6 = Callback7
				local Callback5 = Callback7
				local StatusCode = nil
				local HttpError = nil
				
				if FFlagSduiRequestCountersModule then
					local Callback3 = Callback7
					local Callback2 = Callback4
					
					Callback7 = function(JoinResults)
						-- upvalues: SduiPageAnalyticsModule (upval), RequestConfig (upval), SduiRequestEndpointForCounters (upval), StatusCode (ref), HttpError (ref), Callback3 (copy)
						SduiPageAnalyticsModule.sendRequestOutcomeCounter(RequestConfig.surfaceKey, SduiRequestEndpointForCounters, "success", StatusCode, HttpError)
						
						return Callback3(JoinResults)
					end
					
					Callback4 = function(p4)
						-- upvalues: SduiPageAnalyticsModule (upval), RequestConfig (upval), SduiRequestEndpointForCounters (upval), StatusCode (ref), HttpError (ref), Callback2 (copy)
						SduiPageAnalyticsModule.sendRequestOutcomeCounter(RequestConfig.surfaceKey, SduiRequestEndpointForCounters, "failure", StatusCode, HttpError)
						
						return Callback2(p4)
					end
				end
				local function v124(p4, p5)
					-- upvalues: v99 (upval), FFlagSduiRequestCountersModule (upval), SduiPageAnalyticsModule (upval), RequestConfig (upval), SduiRequestEndpointForCounters (upval), StatusCode (ref), HttpError (ref), Callback5 (copy), FFlagLuaAppEnableSduiHomePage (upval), CompleteActiveRequest (upval), completeActiveRequest (upval), ConfigKey (upval), Callback4 (ref)
					local v4 = v99(p4)
					
					if v4 == nil then
						(if FFlagLuaAppEnableSduiHomePage then CompleteActiveRequest else completeActiveRequest)(ConfigKey, false, p4)
						
						return Callback4(if p5 == nil then p4 else p5)
					end
					if FFlagSduiRequestCountersModule then
						SduiPageAnalyticsModule.sendRequestOutcomeCounter(RequestConfig.surfaceKey, SduiRequestEndpointForCounters, "failure", StatusCode, HttpError)
					end
					Callback5(v4)
					
					return (if FFlagLuaAppEnableSduiHomePage then CompleteActiveRequest else completeActiveRequest)(ConfigKey, false, p4)
				end
				
				local CallbackResult = Callback(function(p4, p5)
					-- upvalues: FFlagHomePageRefetchOnDataHydrationAccountReset (upval), v1 (upval), RequestConfig (upval), SduiPageAnalyticsModule (upval), Callback6 (copy), FFlagSduiReleaseSearchResultsPageState (upval), v2 (upval), LoadTimer (upval), FFlagLuaAppEnableSduiHomePage (upval), Enabled (upval), T1 (upval), ConfigKey (upval), FFlagSduiRequestCountersModule (upval), StatusCode (ref), HttpError (ref), SduiRequestStatus (upval), FFlagLuaAppSduiSearchAutocomplete (upval), p3 (upval), FFlagLuaAppEnableSduiApiStoreInFlightFix (upval), T2 (upval), Callback7 (ref), v124 (copy), SduiStreamingResponseHandlerModule (upval), CompleteActiveRequest (upval), completeActiveRequest (upval), v3 (upval), SduiParseHelpers (upval), SduiLogger (upval), SduiErrors (upval), processSduiResponse (upval), Url (upval), CachedItem (upval), FFlagPromptsEdpOpenReplaceOnFetch (upval), CryoModule (upval), checkAndReportStaleResponse (upval), shouldApplyResponse (upval)
					if FFlagHomePageRefetchOnDataHydrationAccountReset then
						local Response: boolean = checkAndReportStaleResponse(v1, RequestConfig, "response")
						if Response then
							return Callback6(nil)
						end
					end
					if FFlagSduiReleaseSearchResultsPageState and v2 and v2.released then
						return Callback6(nil)
					end
					LoadTimer.logUiResponseReceived()
					
					if not FFlagLuaAppEnableSduiHomePage or not Enabled then
						if FFlagSduiReleaseSearchResultsPageState then
							if v2 and T1[ConfigKey] == v2 then
								T1[ConfigKey] = nil
							end
						else
							T1[ConfigKey] = false
						end
					end
					SduiPageAnalyticsModule.sendPageStatusEvent(RequestConfig.surfaceKey, p5.statusCode, p5.httpError)
					
					if FFlagSduiRequestCountersModule then
						StatusCode = p5.statusCode
						HttpError = p5.httpError
					end
					if p4 then
						local StatusCode1 = p5.statusCode
						local HttpError1 = p5.httpError
						local Number = if StatusCode1 then tonumber(StatusCode1) else nil
						local IsWasTransportFailure = p5.wasTransportFailure == true
						
						if Number and Number >= 400 or HttpError1 and HttpError1 ~= Enum.HttpError.OK or IsWasTransportFailure then
							LoadTimer.updateRequestStatus(SduiRequestStatus.FailedToLoad)
							
							if not FFlagLuaAppEnableSduiHomePage and not FFlagLuaAppSduiSearchAutocomplete or shouldApplyResponse(RequestConfig, p3) then
								return v124(p5)
							end
							if (FFlagLuaAppEnableSduiApiStoreInFlightFix or FFlagLuaAppSduiSearchAutocomplete) and not Enabled then
								local Entry = T2[ConfigKey]
								
								if Entry then
									T2[ConfigKey] = nil
									Entry.resolve(nil)
								end
							end
							return Callback7(nil)
						else
							LoadTimer.updateRequestStatus(SduiRequestStatus.LoadedFromNetwork)
							
							if (FFlagLuaAppEnableSduiHomePage or FFlagLuaAppSduiSearchAutocomplete) and not shouldApplyResponse(RequestConfig, p3) then
								if (FFlagLuaAppEnableSduiApiStoreInFlightFix or FFlagLuaAppSduiSearchAutocomplete) and not Enabled then
									local Entry = T2[ConfigKey]
									
									if Entry then
										T2[ConfigKey] = nil
										Entry.resolve(nil)
									end
								end
								return Callback7(nil)
							else
								local ResponseBody = p5.responseBody
								SduiPageAnalyticsModule.sendPagePayloadSizeEvent(RequestConfig.surfaceKey, ResponseBody)
								
								if SduiStreamingResponseHandlerModule then
									local FinalizeResult = SduiStreamingResponseHandlerModule.finalize(ResponseBody)
									
									if FinalizeResult.ok then
										(if FFlagLuaAppEnableSduiHomePage then CompleteActiveRequest else completeActiveRequest)(ConfigKey, true, FinalizeResult.value, v3)
										
										return Callback7(FinalizeResult.value)
									else
										SduiLogger.reportError(SduiErrors.SduiErrorType.FailedToFetchPage, {
											message = SduiParseHelpers.stringifyValue(FinalizeResult.value),
											name = RequestConfig.surfaceKey
										}, RequestConfig.surfaceKey)
										LoadTimer.updateRequestStatus(SduiRequestStatus.FailedToLoad)
										
										return v124(FinalizeResult.value)
									end
								else
									local Success, Result, Result3 = pcall(processSduiResponse, p5)
									
									if not Success then
										SduiLogger.reportError(SduiErrors.SduiErrorType.FailedToFetchPage, {
											message = `handleSduiApiResponse not successful for {Url} err {SduiParseHelpers.stringifyValue(Result)}`,
											name = RequestConfig.surfaceKey
										}, RequestConfig.surfaceKey)
										
										return v124(Result, CachedItem)
									end
									local JoinResults = {}
									
									if FFlagPromptsEdpOpenReplaceOnFetch and RequestConfig.replaceOnFetch then
										local DataResult = CachedItem.data(false)
										
										for i, Value in Result do
											JoinResults[i] = Value
										end
										if DataResult then
											for i1 in DataResult do
												if Result[i1] == nil then
													JoinResults[i1] = CryoModule.None
												end
											end
										end
									elseif next(Result) then
										local DataResult = CachedItem.data(false)
										
										for i2, Value1 in Result do
											local DataResultEntry = DataResult and DataResult[i2]
											JoinResults[i2] = if DataResultEntry then CryoModule.Dictionary.join(DataResultEntry, Value1) else Value1
										end
									elseif RequestConfig.clearOnEmptyResponse and RequestConfig.configKey then
										JoinResults[RequestConfig.configKey] = {}
									end;
									(if FFlagLuaAppEnableSduiHomePage then CompleteActiveRequest else completeActiveRequest)(ConfigKey, true, JoinResults, Result3)
									
									return Callback7(JoinResults)
								end
							end
						end
					else
						if not FFlagLuaAppEnableSduiHomePage and not FFlagLuaAppSduiSearchAutocomplete or shouldApplyResponse(RequestConfig, p3) then
							return v124(p5)
						end
						if (FFlagLuaAppEnableSduiApiStoreInFlightFix or FFlagLuaAppSduiSearchAutocomplete) and not Enabled then
							local Entry = T2[ConfigKey]
							
							if Entry then
								T2[ConfigKey] = nil
								Entry.resolve(nil)
							end
						end
						return Callback7(nil)
					end
				end)
				
				if CallbackResult ~= nil then
					Callback1(CallbackResult)
				end
			end)
		end
		
		local BodyFromPostConfig = if PostConfig then SduiApiStorePostConfigModule.getBodyFromPostConfig(PostConfig) else nil
		local ContentTypeHeaderFromPostConfig = if PostConfig then SduiApiStorePostConfigModule.getContentTypeHeaderFromPostConfig(PostConfig) else nil
		local ResolveResult = SduiRetryPolicyModule.resolve(RequestConfig.retry)
		
		if FFlagSduiRequestCountersModule and ResolveResult ~= nil then
			local OnRetryFunction = ResolveResult.onRetry
			ResolveResult = CryoModule.Dictionary.join(ResolveResult, {
				onRetry = function(p6)
					-- upvalues: OnRetryFunction (copy), SduiPageAnalyticsModule (upval), RequestConfig (copy), SduiRequestEndpointForCounters (copy)
					if OnRetryFunction ~= nil then
						OnRetryFunction(p6)
					end
					SduiPageAnalyticsModule.sendRequestRetryCounter(RequestConfig.surfaceKey, SduiRequestEndpointForCounters, p6)
				end
			})
		end
		local Data = {
			url = Url,
			method = Post,
			body = BodyFromPostConfig,
			contentType = ContentTypeHeaderFromPostConfig,
			accept = if IsResponseTypeMatch then "application/json" else "application/x-protobuf",
			analyticsKey = RequestConfig.surfaceKey,
			priority = SduiPageRequestPriority,
			retry = ResolveResult,
			deadlineSec = if p1 and p1.requestDeadlineSec then p1.requestDeadlineSec else SduiRetryPolicyModule.getRequestDeadlineSec(),
			network = p1 and p1.network or nil,
			delivery = if SduiStreamingResponseHandlerModule then {
				mode = "streaming",
				onMessage = SduiStreamingResponseHandlerModule.handleChunk
			} else { mode = "buffered" }
		}
		
		return createRequestPromise(function(Callback)
			-- upvalues: SendSduiHttpRequestModule (upval), Data (copy)
			local SendSduiHttpRequestModuleResult = SendSduiHttpRequestModule(Data)
			SendSduiHttpRequestModuleResult:andThen(function(Result)
				-- upvalues: Callback (copy)
				Callback(true, Result)
			end, function(p6)
				-- upvalues: Callback (copy)
				if typeof(p6) == "table" and (p6.statusCode ~= nil or p6.httpError ~= nil) then
					Callback(true, p6)
				else
					Callback(false, p6)
				end
			end)
			
			return function()
				-- upvalues: SendSduiHttpRequestModuleResult (copy)
				SendSduiHttpRequestModuleResult:cancel()
			end
		end)
	end
	
	v1 = CreateDataResolverFunction({
		queueProcessDelaySec = 0,
		supportsMultiGet = false,
		cache = DataCache,
		fetchFn = fetchFunction,
		requestTimeoutSec = SduiRetryPolicyModule.getFetchTimeoutSec(),
		onBeforeClear = if FFlagHomePageRefetchOnDataHydrationAccountReset then function()
			-- upvalues: T2 (ref), T1 (ref), RequestConfigs (ref), T (ref), T3 (ref), FFlagSduiReleaseSearchResultsPageState (upval), T4 (ref)
			local T5 = T2
			T2 = {}
			T1 = {}
			RequestConfigs = {}
			
			if T ~= nil then
				T = {}
			end
			T3 = {}
			
			if FFlagSduiReleaseSearchResultsPageState then
				T4 = {}
			end
			for _, Value in T5 do
				Value.resolve(nil)
			end
		end else nil
	})
	
	local function fetchIfNeeded(JoinResult, p6)
		-- upvalues: SduiResponseType (upval), FFlagLuaAppEnableSduiHomePage (upval), SduiRequestConcurrencyPolicy (upval), FFlagHomePageRefetchOnDataHydrationAccountReset (upval), v1 (ref), GetLocalPlayerUserIdFunction (upval), T (ref), fetchFunction (copy), SduiPageAnalyticsModule (upval), DataCache (copy), RequestConfigs (ref), T2 (ref), PromiseModule (upval), checkAndReportStaleResponse (upval)
		if JoinResult.responseType == nil then
			JoinResult.responseType = SduiResponseType.Protobuf
		end
		local ConfigKey = JoinResult.configKey or JoinResult.url
		local IsConcurrencyPolicyMatch: boolean = FFlagLuaAppEnableSduiHomePage and JoinResult.concurrencyPolicy == SduiRequestConcurrencyPolicy.LatestWins
		JoinResult.configKey = ConfigKey
		JoinResult.loadTimer.logUiRequestQueued()
		
		if FFlagHomePageRefetchOnDataHydrationAccountReset then
			JoinResult.accountGeneration = v1.getAccountGeneration(false)
			JoinResult.accountPlayerId = GetLocalPlayerUserIdFunction()
		end
		if FFlagLuaAppEnableSduiHomePage and IsConcurrencyPolicyMatch then
			local ConcurrencyKey = JoinResult.concurrencyKey or ConfigKey
			local T1 = T
			local A = (T1[ConcurrencyKey] or 0) + 1
			T1[ConcurrencyKey] = A
			
			return fetchFunction(ConfigKey, v1.getCachedItem(ConfigKey), JoinResult, function(): boolean
				-- upvalues: T1 (copy), ConcurrencyKey (copy), A (copy)
				return T1[ConcurrencyKey] == A
			end):andThen(function(Result)
				-- upvalues: FFlagHomePageRefetchOnDataHydrationAccountReset (upval), v1 (upval), JoinResult (copy), SduiPageAnalyticsModule (upval), DataCache (upval), ConfigKey (copy), checkAndReportStaleResponse (upval)
				if FFlagHomePageRefetchOnDataHydrationAccountReset and Result ~= nil then
					local CacheCommit: boolean = checkAndReportStaleResponse(v1, JoinResult, "cacheCommit")
					if CacheCommit then
						return nil
					end
				end
				if Result ~= nil and not JoinResult.enableInputDataMerge then
					DataCache.updateItems({ [ConfigKey] = Result })
				end
				return Result
			end)
		end
		RequestConfigs[ConfigKey] = JoinResult
		local _, AndFetchItem2 = v1.getAndFetchItem(ConfigKey, if p6 then function(): boolean
			return true
		end else nil, JoinResult.staleTimeSec)
		
		if not AndFetchItem2 then
			return PromiseModule.resolve()
		end
		if not T2[ConfigKey] then
			local Resolve = nil
			local Reject = nil
			local NewPromise = PromiseModule.new(function(p7, p8)
				-- upvalues: Resolve (ref), Reject (ref)
				Resolve = p7
				Reject = p8
			end)
			NewPromise:catch(function(_) end)
			T2[ConfigKey] = { promise = NewPromise, resolve = Resolve, reject = Reject }
		end
		return T2[ConfigKey].promise
	end
	
	local function forEachInputData(p6, Callback)
		-- upvalues: v1 (ref), T3 (ref)
		local DataResult = v1.getCachedItem(p6).data(false)
		
		if DataResult == nil then return end
		for i in DataResult do
			local Entry = T3[i]
			local GetResult = if Entry then Entry.get(false) else nil
			
			if GetResult ~= nil and Callback(i, GetResult) then break end
		end
	end
	
	local function setInputDataField(p7, p8, Key, p9): boolean
		-- upvalues: v1 (ref), T3 (ref)
		local DataResult = v1.getCachedItem(p7).data(false)
		local Entry = T3[p8]
		
		if DataResult == nil or DataResult[p8] == nil or Entry == nil then
			return false
		end
		local GetResult = Entry.get(false)
		local GetResultEntry = if GetResult then GetResult[Key] else nil
		
		if GetResultEntry == nil or p9 == nil or typeof(p9) ~= typeof(GetResultEntry) then
			return false
		else
			local Copy = table.clone(GetResult)
			Copy[Key] = p9
			Entry.set(Copy)
			
			return true
		end
	end
	
	SeedFromDecodedResponse = function(p7)
		-- upvalues: RequestConfigs (ref), SduiResponseType (upval), v1 (ref), HandleSduiApiResponseModule (upval), SduiProtobufResponseHelpersModule (upval), FFlagSduiReleaseSearchResultsPageState (upval), T4 (ref), T3 (ref), SignalsModule (upval), getInputDataSignals (copy), FFlagSduiFreshInputDataSignalOnRebuild (upval), setInputDataSignals (copy), FFlagSduiAllowNoConfigsBuilt (upval), SduiLogger (upval), SduiErrors (upval), SduiParseHelpers (upval), DataCache (copy), AccumulateSduiCacheSubEntriesModule (upval)
		local ConfigKey = p7.configKey
		local LoadTimer = p7.loadTimer
		
		if p7.requestConfig == nil then
			LoadTimer.logUiRequestQueued()
			RequestConfigs[ConfigKey] = {
				url = `inline://{ConfigKey}`,
				surfaceKey = p7.surfaceKey,
				configKey = ConfigKey,
				loadTimer = LoadTimer,
				apiProto = p7.apiProto,
				responseType = SduiResponseType.Protobuf
			}
		else
			RequestConfigs[ConfigKey] = p7.requestConfig
		end
		local RequestConfig = p7.requestConfig
		local DataResult = v1.getCachedItem(ConfigKey).data(false)
		local Success, Result = pcall(function()
			-- upvalues: HandleSduiApiResponseModule (upval), p7 (copy), LoadTimer (copy), ConfigKey (copy), SduiProtobufResponseHelpersModule (upval), RequestConfig (copy), FFlagSduiReleaseSearchResultsPageState (upval), T4 (upval), T3 (upval), SignalsModule (upval), getInputDataSignals (upval), FFlagSduiFreshInputDataSignalOnRebuild (upval), setInputDataSignals (upval), FFlagSduiAllowNoConfigsBuilt (upval)
			return HandleSduiApiResponseModule({
				paginateResponse = false,
				cacheSingleEntryWithIdentifier = true,
				response = {
					statusCode = 200,
					responseBody = p7.decodedResponse,
					stats = {}
				},
				loadTimer = LoadTimer,
				surfaceKey = p7.surfaceKey,
				configCacheKey = ConfigKey,
				decodeResponse = function(p8)
					return p8
				end,
				parseHydrationDataFromResponse = SduiProtobufResponseHelpersModule.parseHydrationDataFromResponse,
				parseTemplateEntriesFromResponse = if RequestConfig == nil then SduiProtobufResponseHelpersModule.parseTemplateEntriesFromResponse else RequestConfig.parseTemplateEntriesFromResponse or SduiProtobufResponseHelpersModule.parseTemplateEntriesFromResponse,
				parsePageEntriesFromResponse = if RequestConfig == nil then SduiProtobufResponseHelpersModule.parsePageEntriesFromResponse else RequestConfig.parsePageEntriesFromResponse or SduiProtobufResponseHelpersModule.parsePageEntriesFromResponse,
				parseLocalizedLiteralsFromResponse = if RequestConfig == nil then SduiProtobufResponseHelpersModule.parseLocalizedLiteralsFromResponse else RequestConfig.parseLocalizedLiteralsFromResponse or SduiProtobufResponseHelpersModule.parseLocalizedLiteralsFromResponse,
				getInputDataSignalsForRequest = if FFlagSduiReleaseSearchResultsPageState then function(Key)
					-- upvalues: FFlagSduiReleaseSearchResultsPageState (upval), ConfigKey (copy), T4 (upval), T3 (upval), SignalsModule (upval)
					if FFlagSduiReleaseSearchResultsPageState then
						local v4 = T4
						
						if v4 ~= nil then
							local v5 = v4[ConfigKey]
							
							if v5 == nil then
								v5 = {}
								v4[ConfigKey] = v5
							end
							v5[Key] = true
						end
					end
					return getInputDataSignals(Key)
				end else getInputDataSignals,
				setInputDataSignalsForRequest = if FFlagSduiFreshInputDataSignalOnRebuild then setInputDataSignals else nil,
				allowNoConfigsBuilt = if RequestConfig == nil or not FFlagSduiAllowNoConfigsBuilt then nil else RequestConfig.allowNoConfigsBuilt,
				mergeStrategy = if RequestConfig == nil then nil else RequestConfig.mergeStrategy,
				enableTemplateCache = if RequestConfig == nil then nil else RequestConfig.enableTemplateCache
			})
		end)
		
		if not Success then
			SduiLogger.reportError(SduiErrors.SduiErrorType.FailedToFetchPage, {
				message = `seedFromDecodedResponse failed for {ConfigKey}: {SduiParseHelpers.stringifyValue(Result)}`,
				name = p7.surfaceKey
			}, p7.surfaceKey)
			error(Result)
		end
		if p7.replace then
			DataCache.replaceItems({ [ConfigKey] = Result })
		else
			DataCache.updateItems({
				[ConfigKey] = AccumulateSduiCacheSubEntriesModule(Result, DataResult)
			})
		end
	end
	
	local function dismissEntry(Title)
		-- upvalues: RequestConfigs (ref), v1 (ref), DataCache (copy)
		local List = {}
		
		if typeof(Title) ~= "string" or Title == "" then
			return List
		end
		for RequestConfig in RequestConfigs do
			local DataResult = v1.getCachedItem(RequestConfig).data(false)
			
			if DataResult then
				local Flag = false
				local T = {}
				
				for i, Value in DataResult do
					if Value and Value.category ~= nil and Value.title == Title then
						Flag = true
					else
						T[i] = Value
					end
				end
				if Flag then
					DataCache.replaceItems({ [RequestConfig] = T })
					table.insert(List, RequestConfig)
				end
			end
		end
		return List
	end
	
	local function releaseConfigKey(Key)
		-- upvalues: T4 (ref), T3 (ref), T5 (copy), RequestConfigs (ref), T1 (ref), T2 (ref), v1 (ref)
		if Key == "" then return end
		local T = T4
		local Entry = if T then T[Key] else nil
		
		if Entry ~= nil then
			for i in Entry do
				T3[i] = nil
				T5[i] = nil
			end
		end
		if T ~= nil then
			T[Key] = nil
		end
		RequestConfigs[Key] = nil
		local Entry1 = T1[Key]
		
		if Entry1 then
			Entry1.released = true
			T1[Key] = nil
		end
		local Entry2 = T2[Key]
		T2[Key] = nil
		
		if Entry2 then
			Entry2.resolve(nil)
		end
		v1.releaseItem(Key)
	end
	
	return {
		fetchIfNeeded = fetchIfNeeded,
		releaseConfigKey = if FFlagSduiReleaseSearchResultsPageState then releaseConfigKey else nil,
		isInFlight = isInFlight,
		clearConfigEntries = function(p8)
			-- upvalues: DataCache (copy)
			if typeof(p8) == "string" and p8 ~= "" then
				DataCache.replaceItems({ [p8] = {} })
			end
		end,
		dismissEntry = if FFlagSduiDismissPromptAction then dismissEntry else nil,
		seedFromDecodedResponse = SeedFromDecodedResponse,
		getData = v1.getCachedItem,
		getInputData = function(p8, p9, p10)
			-- upvalues: FFlagSduiFreshInputDataSignalOnRebuild (upval), T5 (copy), SignalsModule (upval), ResolveSduiCacheEntryModule (upval), T3 (ref), getInputDataSignalsGeneration (copy)
			local Text = if p9 and p9 ~= "" then `{p8}_{p9}` else nil
			
			if FFlagSduiFreshInputDataSignalOnRebuild and p10 then
				local Text1 = Text or p8
				getInputDataSignalsGeneration(Text1).get(p10)
			end
			local ResolveSduiCacheEntryModuleResult = ResolveSduiCacheEntryModule(T3, p8, Text)
			
			if ResolveSduiCacheEntryModuleResult == nil then
				return nil
			else
				return ResolveSduiCacheEntryModuleResult.get(p10 ~= nil and p10)
			end
		end,
		forEachInputData = if FFlagSduiApiStoreUpdateInputData then forEachInputData else nil,
		setInputDataField = if FFlagSduiApiStoreUpdateInputData then setInputDataField else nil,
		getRootConfig = function(p8, p9, p10)
			-- upvalues: v1 (ref), FFlagSduiAlwaysCacheWithIdentifier (upval), ResolveSduiCacheEntryModule (upval)
			local DataResult = v1.getCachedItem(p8).data(p9)
			local ResolveSduiCacheEntryModuleResult = if FFlagSduiAlwaysCacheWithIdentifier then ResolveSduiCacheEntryModule(DataResult, p8, p10) else DataResult and DataResult[p10 or p8]
			
			return if ResolveSduiCacheEntryModuleResult then ResolveSduiCacheEntryModuleResult.config else nil
		end,
		getTitle = function(p8, p9, p10)
			-- upvalues: v1 (ref), FFlagSduiAlwaysCacheWithIdentifier (upval), ResolveSduiCacheEntryModule (upval)
			local DataResult = v1.getCachedItem(p8).data(p9)
			local ResolveSduiCacheEntryModuleResult = if FFlagSduiAlwaysCacheWithIdentifier then ResolveSduiCacheEntryModule(DataResult, p8, p10) else DataResult and DataResult[p10 or p8]
			
			return if ResolveSduiCacheEntryModuleResult and ResolveSduiCacheEntryModuleResult.title ~= "" then ResolveSduiCacheEntryModuleResult.title else nil
		end,
		getDataUpdatedTimestamp = function(p8, p9, p10)
			-- upvalues: v1 (ref), FFlagSduiAlwaysCacheWithIdentifier (upval), ResolveSduiCacheEntryModule (upval)
			local DataResult = v1.getCachedItem(p8).data(p9)
			local ResolveSduiCacheEntryModuleResult = if FFlagSduiAlwaysCacheWithIdentifier then ResolveSduiCacheEntryModule(DataResult, p8, p10) else DataResult and DataResult[p10 or p8]
			
			return if ResolveSduiCacheEntryModuleResult then ResolveSduiCacheEntryModuleResult.dataUpdatedTimestamp else nil
		end,
		getAccountGeneration = if FFlagHomePageRefetchOnDataHydrationAccountReset then v1.getAccountGeneration else nil,
		getEntrySurfacing = function(p8, p9, p10)
			-- upvalues: v1 (ref), FFlagSduiAlwaysCacheWithIdentifier (upval), ResolveSduiCacheEntryModule (upval)
			local DataResult = v1.getCachedItem(p8).data(p10)
			local ResolveSduiCacheEntryModuleResult = if FFlagSduiAlwaysCacheWithIdentifier then ResolveSduiCacheEntryModule(DataResult, p8, p9) else DataResult and DataResult[p9 or p8]
			
			return if ResolveSduiCacheEntryModuleResult then ResolveSduiCacheEntryModuleResult.surfacing else nil
		end,
		loadMoreFromApi = function(p8)
			-- upvalues: RequestConfigs (ref), SduiLogger (upval), SduiErrors (upval), PromiseModule (upval), v1 (ref), FFlagSduiAlwaysCacheWithIdentifier (upval), ResolveSduiCacheEntryModule (upval), CryoModule (upval), fetchIfNeeded (copy)
			local RequestConfig = RequestConfigs[p8.configKey]
			
			if not RequestConfig then
				SduiLogger.reportError(SduiErrors.SduiErrorType.FailedToPaginateRequest, { message = `No requestData for {p8.configKey}` }, "unknown")
				
				return PromiseModule.resolve()
			end
			local DataResult = v1.getCachedItem(p8.configKey).data(false)
			local ResolveSduiCacheEntryModuleResult = if FFlagSduiAlwaysCacheWithIdentifier then ResolveSduiCacheEntryModule(DataResult, p8.configKey, p8.identifier) else DataResult and DataResult[p8.identifier or p8.configKey]
			
			if not ResolveSduiCacheEntryModuleResult then
				SduiLogger.reportError(SduiErrors.SduiErrorType.FailedToPaginateRequest, {
					message = `No entry data for {p8.configKey}`,
					name = RequestConfig.surfaceKey
				}, RequestConfig.surfaceKey)
				
				return PromiseModule.resolve()
			end
			local NextPageUrl = ResolveSduiCacheEntryModuleResult.nextPageUrl
			
			if not NextPageUrl or NextPageUrl == "" then
				return PromiseModule.resolve()
			end
			local Data = {
				isPaginated = true,
				url = NextPageUrl,
				loadTimer = p8.loadTimer
			}
			
			if RequestConfig.postConfig and ResolveSduiCacheEntryModuleResult.nextPagePostBody then
				Data.postConfig = CryoModule.Dictionary.join(RequestConfig.postConfig, {
					body = ResolveSduiCacheEntryModuleResult.nextPagePostBody
				})
			end
			return fetchIfNeeded(CryoModule.Dictionary.join(RequestConfig, Data), true)
		end,
		refreshFromApi = function(p9)
			-- upvalues: RequestConfigs (ref), SduiLogger (upval), SduiErrors (upval), PromiseModule (upval), CryoModule (upval), FFlagSduiStreamingRefreshReplacesInputData (upval), fetchIfNeeded (copy)
			local RequestConfig = RequestConfigs[p9.configKey]
			
			if not RequestConfig then
				SduiLogger.reportError(SduiErrors.SduiErrorType.FailedToFetchPage, { message = `No requestData for refresh: {p9.configKey}` }, "unknown")
				
				return PromiseModule.resolve()
			end
			if RequestConfig.refresh then
				return RequestConfig.refresh(p9.loadTimer)
			end
			local Data = {
				url = (if RequestConfig.buildRefreshUrl then RequestConfig.buildRefreshUrl() else nil) or RequestConfig.url,
				loadTimer = p9.loadTimer,
				isPaginated = CryoModule.None
			}
			
			if FFlagSduiStreamingRefreshReplacesInputData and not RequestConfig.enableInputDataMerge then
				Data.enableInputDataMerge = false
			end
			if RequestConfig.postConfig then
				local RefreshPostBody = if RequestConfig.buildRefreshPostBody then RequestConfig.buildRefreshPostBody() else nil
				
				if RefreshPostBody then
					Data.postConfig = CryoModule.Dictionary.join(RequestConfig.postConfig, { body = RefreshPostBody })
				end
			end
			return fetchIfNeeded(CryoModule.Dictionary.join(RequestConfig, Data), true)
		end
	}
end