local Parent = script:FindFirstAncestor("SduiFeature").Parent
local DataStatus = require(Parent.Data.DataStatus).DataStatus
local PromiseModule = require(Parent.Promise)
local SignalsModule = require(Parent.Signals)
local HostScopeModule = require(Parent.Host.HostScope)
local GetRuntimeHostFunction = require(Parent.Host.RuntimeHost).getRuntimeHost
local BuildRequestModule = require(Parent.HttpClient.buildRequest)
local ChildNodeFunction = require(Parent.SduiRenderer.createSduiNode).childNode
local DecodeSduiResponseModule = require(Parent.SduiBuilder.Response.decodeSduiResponse)
local GetSduiPageAnalyticsFunction = require(Parent.SduiBuilder.lazySduiModules).getSduiPageAnalytics
local GetSduiProtobufResponseHelpersFunction = require(Parent.SduiBuilder.lazySduiModules).getSduiProtobufResponseHelpers
local GetSduiRetryPolicyFunction = require(Parent.SduiBuilder.lazySduiModules).getSduiRetryPolicy
local GetSduiClientPageScopeModule = require(Parent.SduiBuilder.getSduiClientPageScope)
local GetSduiServiceDependenciesStoreModule = require(Parent.SduiBuilder.getSduiServiceDependenciesStore)
local HandleSduiApiResponseModule = require(Parent.SduiBuilder.Response.handleSduiApiResponse)
local ResolveSduiCacheEntryModule = require(Parent.SduiBuilder.Response.resolveSduiCacheEntry)
local TemplateLocaleModule = require(Parent.SduiBuilder.templateLocale)
local BuildSduiContextModule = require(Parent.SduiPage.buildSduiContext)
local AddSduiProtocolFieldsModule = require(Parent.SduiPage.addSduiProtocolFields)
local BuildPageRequestModule = require(Parent.PageRuntime.buildPageRequest)
local GetSduiRequestEndpointForCountersModule = require(Parent.SduiPage.getSduiRequestEndpointForCounters)
local InputDataHooksModule = require(Parent.SduiPage.inputDataHooks)
local FetchSduiTemplatesModule = require(Parent.SduiPage.fetchSduiTemplates)
local PrewarmSduiTemplatesModule = require(Parent.SduiPage.prewarmSduiTemplates)
local ReadHostFlagsModule = require(Parent.PageRuntime.readHostFlags)
local ResolveRootEntryModule = require(Parent.SduiPage.resolveRootEntry)
local ResolveSduiRouteIdentityModule = require(Parent.SduiPage.resolveSduiRouteIdentity)
local SduiProtoModule = require(Parent.SduiPage.sduiProto)
local SduiRequestSourcesModule = require(Parent.SduiPage.sduiRequestSources)
local SendSduiSettledTelemetryModule = require(Parent.SduiPage.sendSduiSettledTelemetry)
local GetSduiFeatureStoreModule = require(script.Parent.getSduiFeatureStore)
local SduiFeatureRebuildsModule = require(script.Parent.sduiFeatureRebuilds)
local Frozen = table.freeze({})
local SduiFeatureSendOptions = HostScopeModule.declare("SduiFeature.sendOptions", function()
	return {}
end)

local function sameKey(p1, p2): boolean
	return (if p1 then p1.key else nil) == (if p2 then p2.key else nil)
end

return function(p1)
	-- upvalues: GetRuntimeHostFunction (copy), GetSduiFeatureStoreModule (copy), ResolveSduiCacheEntryModule (copy), DataStatus (copy), GetSduiRequestEndpointForCountersModule (copy), BuildRequestModule (copy), SduiFeatureSendOptions (copy), GetSduiRetryPolicyFunction (copy), GetSduiPageAnalyticsFunction (copy), SduiProtoModule (copy), DecodeSduiResponseModule (copy), GetSduiClientPageScopeModule (copy), InputDataHooksModule (copy), GetSduiProtobufResponseHelpersFunction (copy), HandleSduiApiResponseModule (copy), TemplateLocaleModule (copy), SduiFeatureRebuildsModule (copy), SendSduiSettledTelemetryModule (copy), Frozen (copy), SduiRequestSourcesModule (copy), BuildPageRequestModule (copy), ReadHostFlagsModule (copy), AddSduiProtocolFieldsModule (copy), FetchSduiTemplatesModule (copy), PromiseModule (copy), PrewarmSduiTemplatesModule (copy), SignalsModule (copy), sameKey (copy), ResolveRootEntryModule (copy), ResolveSduiRouteIdentityModule (copy), BuildSduiContextModule (copy), GetSduiServiceDependenciesStoreModule (copy), ChildNodeFunction (copy)
	local SurfaceKey = p1.surfaceKey
	local ContentIdentifier = p1.contentIdentifier
	local Templates = p1.templates
	
	local function _()
		-- upvalues: GetRuntimeHostFunction (upval)
		return GetRuntimeHostFunction().navigation.currentRoute(false) or ""
	end
	
	local _ = function(p2)
		-- upvalues: GetSduiFeatureStoreModule (upval)
		return (GetSduiFeatureStoreModule().entry(p2))
	end
	
	local function inputDataOf(KeyOfResult)
		-- upvalues: GetSduiFeatureStoreModule (upval), ResolveSduiCacheEntryModule (upval), ContentIdentifier (copy)
		local DataResult = GetSduiFeatureStoreModule().entry(KeyOfResult).data(false)
		local ResolveSduiCacheEntryModuleResult = ResolveSduiCacheEntryModule(if DataResult then DataResult.inputData else nil, KeyOfResult, if ContentIdentifier then `{KeyOfResult}_{ContentIdentifier}` else nil)
		
		return if ResolveSduiCacheEntryModuleResult then ResolveSduiCacheEntryModuleResult.get(false) else nil
	end
	
	local function isFreshKey(KeyOfResult): boolean
		-- upvalues: GetSduiFeatureStoreModule (upval), DataStatus (upval)
		local SduiFeatureStoreModule = GetSduiFeatureStoreModule()
		
		return not SduiFeatureStoreModule.peek(KeyOfResult) and (SduiFeatureStoreModule.status(KeyOfResult)(false) ~= DataStatus.Failed and (not SduiFeatureStoreModule.isInFlight(KeyOfResult) and GetSduiFeatureStoreModule().entry(KeyOfResult).data(false) ~= nil))
	end
	
	local t = {}
	
	local _ = function(p2)
		-- upvalues: t (copy), GetSduiRequestEndpointForCountersModule (upval), BuildRequestModule (upval)
		local Entry = t[p2.name]
		
		if Entry then
			return Entry
		else
			local SduiRequestEndpointForCountersModule = GetSduiRequestEndpointForCountersModule(BuildRequestModule.sduiRequestUrl(p2))
			t[p2.name] = SduiRequestEndpointForCountersModule
			
			return SduiRequestEndpointForCountersModule
		end
	end
	
	local function optionsOnce(Request, Package, Response, SurfaceKey1)
		-- upvalues: SurfaceKey (copy), SduiFeatureSendOptions (upval), GetSduiRetryPolicyFunction (upval), GetSduiPageAnalyticsFunction (upval), GetRuntimeHostFunction (upval), t (copy), GetSduiRequestEndpointForCountersModule (upval), BuildRequestModule (upval), SduiProtoModule (upval), DecodeSduiResponseModule (upval)
		local Text: string = `{SurfaceKey}/{Request.name}`
		local GetResult = SduiFeatureSendOptions.get()
		local GetResultEntry = GetResult[Text]
		
		if GetResultEntry then
			return GetResultEntry
		end
		local v1 = nil
		local ResolveResult = GetSduiRetryPolicyFunction().resolve(nil)
		
		if ResolveResult then
			function ResolveResult.onRetry(p2)
				-- upvalues: GetSduiPageAnalyticsFunction (upval), SurfaceKey1 (copy), GetRuntimeHostFunction (upval), Request (copy), t (upval), GetSduiRequestEndpointForCountersModule (upval), BuildRequestModule (upval)
				local SendRequestRetryCounterFunction: (any, any, any, any) -> () = GetSduiPageAnalyticsFunction().sendRequestRetryCounter
				local CurrentRouteResult = GetRuntimeHostFunction().navigation.currentRoute(false) or ""
				local Entry = t[Request.name]
				local Entry1 = nil
				
				if Entry then
					Entry1 = Entry
				else
					local SduiRequestEndpointForCountersModule = GetSduiRequestEndpointForCountersModule(BuildRequestModule.sduiRequestUrl(Request))
					t[Request.name] = SduiRequestEndpointForCountersModule
					Entry1 = SduiRequestEndpointForCountersModule
				end
				SendRequestRetryCounterFunction(SurfaceKey1, CurrentRouteResult, Entry1, p2)
			end
		end
		local config = {
			decode = function(Body)
				-- upvalues: v1 (ref), SduiProtoModule (upval), Package (copy), Response (copy), DecodeSduiResponseModule (upval), SurfaceKey1 (copy)
				local V54 = v1 or SduiProtoModule.bodyDecoder(SduiProtoModule.resolveMessage(Package, Response))
				v1 = V54
				
				return DecodeSduiResponseModule({
					body = Body,
					decodeResponse = V54,
					surfaceKey = SurfaceKey1,
					configCacheKey = SurfaceKey1
				})
			end,
			retry = ResolveResult,
			priority = GetSduiRetryPolicyFunction().getRequestPriority(),
			analyticsKey = SurfaceKey1
		}
		GetResult[Text] = config
		
		return config
	end
	
	local function onStale(p2)
		-- upvalues: GetSduiPageAnalyticsFunction (upval), SurfaceKey (copy)
		GetSduiPageAnalyticsFunction().sendStaleResponseDiscarded(SurfaceKey, "buffered", p2)
	end
	
	local function applyFeatureResponse(p2, ConfigCacheKey, InputData, AllowNoConfigsBuilt, RequestLocale)
		-- upvalues: GetSduiClientPageScopeModule (upval), InputDataHooksModule (upval), GetSduiProtobufResponseHelpersFunction (upval), HandleSduiApiResponseModule (upval), SurfaceKey (copy), Templates (copy)
		local SduiClientPageScopeModule = GetSduiClientPageScopeModule(ConfigCacheKey)
		local InputDataHooksModuleResult, InputDataHooksModuleResult2 = InputDataHooksModule(InputData)
		local SduiProtobufResponseHelpers = GetSduiProtobufResponseHelpersFunction()
		
		return {
			entries = HandleSduiApiResponseModule(p2, {
				surfaceKey = SurfaceKey,
				configCacheKey = ConfigCacheKey,
				parseHydrationDataFromResponse = SduiProtobufResponseHelpers.parseHydrationDataFromResponse,
				parseTemplateEntriesFromResponse = SduiProtobufResponseHelpers.parseTemplateEntriesFromResponse,
				parsePageEntriesFromResponse = SduiProtobufResponseHelpers.parsePageEntriesFromResponse,
				parseLocalizedLiteralsFromResponse = SduiProtobufResponseHelpers.parseLocalizedLiteralsFromResponse,
				getInputDataSignalsForRequest = InputDataHooksModuleResult,
				setInputDataSignalsForRequest = InputDataHooksModuleResult2,
				allowNoConfigsBuilt = AllowNoConfigsBuilt,
				enableTemplateCache = Templates ~= nil,
				isRebuild = AllowNoConfigsBuilt,
				requestLocale = RequestLocale
			}),
			inputData = InputData,
			pageScope = SduiClientPageScopeModule
		}
	end
	
	local function requestOf(ConfigCacheKey, Name, Request, Callback)
		-- upvalues: TemplateLocaleModule (upval), SduiFeatureRebuildsModule (upval), SurfaceKey (copy), applyFeatureResponse (copy), GetSduiRetryPolicyFunction (upval), SendSduiSettledTelemetryModule (upval), GetRuntimeHostFunction (upval), t (copy), GetSduiRequestEndpointForCountersModule (upval), BuildRequestModule (upval), onStale (copy)
		local Callback1 = nil
		local v1 = false
		local CurrentResult = nil
		
		return {
			send = function()
				-- upvalues: CurrentResult (ref), TemplateLocaleModule (upval), Callback (copy), Callback1 (ref), v1 (ref)
				CurrentResult = TemplateLocaleModule.current()
				local CallbackResult, CallbackResult2, CallbackResult3 = Callback()
				Callback1 = CallbackResult2
				v1 = CallbackResult3 == true
				
				return CallbackResult
			end,
			apply = function(p2, _)
				-- upvalues: SduiFeatureRebuildsModule (upval), SurfaceKey (upval), ConfigCacheKey (copy), applyFeatureResponse (upval), CurrentResult (ref), TemplateLocaleModule (upval)
				local ApplyingResult = SduiFeatureRebuildsModule.applying(SurfaceKey, ConfigCacheKey, function()
					-- upvalues: applyFeatureResponse (upval), p2 (copy), ConfigCacheKey (upval), CurrentResult (upval)
					return (applyFeatureResponse(p2, ConfigCacheKey, {}, false, CurrentResult))
				end)
				SduiFeatureRebuildsModule.register(SurfaceKey, ConfigCacheKey, CurrentResult or TemplateLocaleModule.current(), function(p3)
					-- upvalues: applyFeatureResponse (upval), p2 (copy), ConfigCacheKey (upval)
					local ApplyFeatureResponseResult = applyFeatureResponse(p2, ConfigCacheKey, table.clone(p3.inputData), true)
					local Copy = table.clone(p3.entries)
					
					for i, entry in ApplyFeatureResponseResult.entries do
						local Tbl = Copy[i]
						
						if Tbl ~= nil and entry.config ~= nil then
							local Copy1 = table.clone(Tbl)
							Copy1.config = entry.config
							Copy1.dataUpdatedTimestamp = entry.dataUpdatedTimestamp
							Copy1.dataVersion = entry.dataVersion
							Copy[i] = Copy1
						end
					end
					return {
						entries = Copy,
						inputData = ApplyFeatureResponseResult.inputData,
						pageScope = p3.pageScope
					}
				end)
				
				return ApplyingResult
			end,
			requestTimeoutSec = GetSduiRetryPolicyFunction().getFetchTimeoutSec(),
			onSettled = function(p3)
				-- upvalues: v1 (ref), Callback1 (ref), SendSduiSettledTelemetryModule (upval), Name (copy), GetRuntimeHostFunction (upval), Request (copy), t (upval), GetSduiRequestEndpointForCountersModule (upval), BuildRequestModule (upval)
				if v1 then return end
				local CallbackResult = if Callback1 then Callback1() else nil
				local Response = if CallbackResult then CallbackResult.state(false).response else nil
				local CurrentRouteResult = GetRuntimeHostFunction().navigation.currentRoute(false) or ""
				local Entry = t[Request.name]
				local Entry1 = nil
				
				if Entry then
					Entry1 = Entry
				else
					local SduiRequestEndpointForCountersModule = GetSduiRequestEndpointForCountersModule(BuildRequestModule.sduiRequestUrl(Request))
					t[Request.name] = SduiRequestEndpointForCountersModule
					Entry1 = SduiRequestEndpointForCountersModule
				end
				SendSduiSettledTelemetryModule(Name, CurrentRouteResult, Entry1, {
					isOk = p3.isOk,
					response = Response,
					isDropped = p3.isDropped,
					undecodedBody = { name = Name }
				})
			end,
			onStale = onStale
		}
	end
	
	local function bodyFields(p2)
		-- upvalues: p1 (copy), Frozen (upval), SduiRequestSourcesModule (upval), SurfaceKey (copy), BuildPageRequestModule (upval), ReadHostFlagsModule (upval), AddSduiProtocolFieldsModule (upval), Templates (copy)
		local ValuesOfFunction = p1.valuesOf
		local ValuesOfResult = if ValuesOfFunction then ValuesOfFunction(p2) else Frozen
		local SduiRequestSourcesModuleResult = SduiRequestSourcesModule(SurfaceKey)
		
		return AddSduiProtocolFieldsModule.addSduiProtocolFields({
			pagination = nil,
			enableTemplateCache = Templates ~= nil,
			clientCapabilities = p1.clientCapabilities
		}, SduiRequestSourcesModuleResult, BuildPageRequestModule({
			requestFields = p1.requestFields,
			systemInfo = p1.systemInfo
		}, {
			readScopeField = nil,
			ownedFields = nil,
			routeParameters = ValuesOfResult,
			flags = ReadHostFlagsModule,
			systemInfo = SduiRequestSourcesModuleResult.systemInfo,
			popPrefetchSessionId = function()
				return nil
			end
		}, { cause = "mount", refresh = false, nextPage = false }).fields, nil)
	end
	
	local function sendContent(p2)
		-- upvalues: p1 (copy), optionsOnce (copy), SurfaceKey (copy), SduiProtoModule (upval), bodyFields (copy), BuildRequestModule (upval)
		local Proto = p1.proto
		local OptionsOnceResult = optionsOnce(p1.request, Proto.package, Proto.response, SurfaceKey)
		
		return if Proto.request then BuildRequestModule.sendRequest(p1.request, {
			message = SduiProtoModule.resolveRequest(Proto.package, Proto.request).new(bodyFields(p2))
		}, OptionsOnceResult) else BuildRequestModule.sendRequest(p1.request, p2, OptionsOnceResult)
	end
	
	local function fetchTemplates(Templates, IsBackground)
		-- upvalues: FetchSduiTemplatesModule (upval), SurfaceKey (copy)
		return FetchSduiTemplatesModule.forSurfaces({
			request = Templates.request,
			surfaces = {
				{
					surfaceKey = SurfaceKey,
					displayLocation = Templates.displayLocation
				}
			},
			isBackground = IsBackground
		})
	end
	
	return table.freeze({
		fetch = function(p2)
			-- upvalues: p1 (copy), isFreshKey (copy), PromiseModule (upval), GetSduiFeatureStoreModule (upval), requestOf (copy), SurfaceKey (copy), DataStatus (upval), sendContent (copy), Templates (copy), PrewarmSduiTemplatesModule (upval), fetchTemplates (copy)
			local KeyOfResult = p1.keyOf(p2, false)
			
			local function fetchKey(p3)
				-- upvalues: isFreshKey (upval), KeyOfResult (copy), PromiseModule (upval), GetSduiFeatureStoreModule (upval), requestOf (upval), SurfaceKey (upval), p1 (upval), DataStatus (upval), p2 (copy)
				if isFreshKey(KeyOfResult) then
					return PromiseModule.resolve(true)
				else
					local SduiFeatureStoreModule = GetSduiFeatureStoreModule()
					
					return SduiFeatureStoreModule.fetchIfNeeded(KeyOfResult, requestOf(KeyOfResult, SurfaceKey, p1.request, p3), {
						shouldForce = SduiFeatureStoreModule.status(KeyOfResult)(false) == DataStatus.Failed,
						isApplicable = function(): boolean
							-- upvalues: p1 (upval), p2 (upval), KeyOfResult (upval)
							return p1.keyOf(p2, false) == KeyOfResult
						end
					}):andThen(function(): boolean
						return false
					end)
				end
			end
			
			local function send()
				-- upvalues: fetchKey (copy), sendContent (upval), p2 (copy)
				return fetchKey(function()
					-- upvalues: sendContent (upval), p2 (upval)
					local SendContentResult, SendContentResult2 = sendContent(p2)
					
					return SendContentResult, function()
						-- upvalues: SendContentResult2 (copy)
						return SendContentResult2
					end
				end)
			end
			
			return if Templates then (if Templates == nil then PromiseModule.resolve(nil) else PrewarmSduiTemplatesModule(SurfaceKey, Templates, function(IsBackground)
				-- upvalues: fetchTemplates (upval), Templates (copy)
				return fetchTemplates(Templates, IsBackground)
			end)):andThen(function()
				-- upvalues: send (copy)
				return send()
			end, function(p3)
				-- upvalues: GetSduiFeatureStoreModule (upval), KeyOfResult (copy), fetchKey (copy), PromiseModule (upval), Templates (upval), PrewarmSduiTemplatesModule (upval), SurfaceKey (upval), fetchTemplates (upval), sendContent (upval), p2 (copy)
				local IsInFlight = GetSduiFeatureStoreModule().isInFlight(KeyOfResult)
				
				return fetchKey(function()
					-- upvalues: IsInFlight (ref), PromiseModule (upval), p3 (copy), Templates (upval), PrewarmSduiTemplatesModule (upval), SurfaceKey (upval), fetchTemplates (upval), sendContent (upval), p2 (upval)
					if IsInFlight then
						local v2 = nil
						
						return (if Templates == nil then PromiseModule.resolve(nil) else PrewarmSduiTemplatesModule(SurfaceKey, Templates, function(IsBackground)
							-- upvalues: fetchTemplates (upval), Templates (copy)
							return fetchTemplates(Templates, IsBackground)
						end)):andThen(function()
							-- upvalues: sendContent (upval), p2 (upval), v2 (ref)
							local SendContentResult, SendContentResult2 = sendContent(p2)
							v2 = SendContentResult2
							
							return SendContentResult
						end), function()
							-- upvalues: v2 (ref)
							return v2
						end, false
					else
						IsInFlight = true
						
						return PromiseModule.reject(p3), nil, true
					end
				end)
			end) else send()
		end,
		prewarm = function()
			-- upvalues: Templates (copy), PromiseModule (upval), PrewarmSduiTemplatesModule (upval), SurfaceKey (copy), fetchTemplates (copy)
			return if Templates == nil then PromiseModule.resolve(nil) else PrewarmSduiTemplatesModule(SurfaceKey, Templates, function(IsBackground)
				-- upvalues: fetchTemplates (upval), Templates (copy)
				return fetchTemplates(Templates, IsBackground)
			end)
		end,
		isFresh = function(p2)
			-- upvalues: isFreshKey (copy), p1 (copy)
			return (isFreshKey(p1.keyOf(p2, false)))
		end,
		status = function(p2)
			-- upvalues: GetSduiFeatureStoreModule (upval), p1 (copy)
			return GetSduiFeatureStoreModule().status(p1.keyOf(p2, false))
		end,
		inputData = function(p2)
			-- upvalues: inputDataOf (copy), p1 (copy)
			return (inputDataOf(p1.keyOf(p2, false)))
		end,
		create = function(p2, p3)
			-- upvalues: GetSduiFeatureStoreModule (upval), ContentIdentifier (copy), SignalsModule (upval), p1 (copy), DataStatus (upval), sameKey (upval), ResolveRootEntryModule (upval), ResolveSduiRouteIdentityModule (upval), Frozen (upval), BuildSduiContextModule (upval), GetSduiServiceDependenciesStoreModule (upval), ChildNodeFunction (upval)
			local SduiFeatureStoreModule = GetSduiFeatureStoreModule()
			local Identifier = p3.identifier or ContentIdentifier
			local Config = nil
			local Computed = SignalsModule.createComputed(function(p4)
				-- upvalues: p3 (copy), Config (ref), p1 (upval), SduiFeatureStoreModule (copy), GetSduiFeatureStoreModule (upval), DataStatus (upval)
				local FieldsResult = p3.fields(p4)
				
				if FieldsResult == nil then
					Config = nil
					
					return nil
				end
				local KeyOfResult = p1.keyOf(FieldsResult, p4)
				local Config1 = Config
				
				if p1.display == "current" or Config1 == nil or Config1.key == KeyOfResult then
					local Config2 = if Config1 and Config1.key == KeyOfResult then Config1 else { key = KeyOfResult, fields = FieldsResult }
					Config = Config2
					
					return Config2
				end
				local Failed = SduiFeatureStoreModule.status(KeyOfResult)(p4)
				GetSduiFeatureStoreModule().entry(KeyOfResult).data(p4)
				
				if Failed == DataStatus.Failed or Failed == DataStatus.Ready and not SduiFeatureStoreModule.peek(KeyOfResult) then
					Config = { key = KeyOfResult, fields = FieldsResult }
				end
				return Config
			end, sameKey)
			
			return table.freeze({
				node = ChildNodeFunction(p2, (SignalsModule.createComputed(function(p4)
					-- upvalues: Computed (copy), GetSduiFeatureStoreModule (upval), ResolveRootEntryModule (upval), Identifier (copy), p1 (upval), ResolveSduiRouteIdentityModule (upval), Frozen (upval), BuildSduiContextModule (upval), GetSduiServiceDependenciesStoreModule (upval)
					local ComputedResult = Computed(p4)
					
					if ComputedResult == nil then
						return nil
					end
					local Key = ComputedResult.key
					local ResolveRootEntryModuleResult = ResolveRootEntryModule(Identifier, GetSduiFeatureStoreModule().entry(Key).data(p4), Key)
					
					if ResolveRootEntryModuleResult == nil or ResolveRootEntryModuleResult.config == nil then
						return nil
					else
						local ValuesOfFunction = p1.valuesOf
						local ResolveSduiRouteIdentityModuleResult = ResolveSduiRouteIdentityModule(p1, if ValuesOfFunction then ValuesOfFunction(ComputedResult.fields) else Frozen, Key)
						
						return {
							config = ResolveRootEntryModuleResult.config,
							sduiContext = BuildSduiContextModule(ResolveSduiRouteIdentityModuleResult, ResolveRootEntryModuleResult.dataUpdatedTimestamp, ResolveRootEntryModuleResult.dataVersion, nil, GetSduiServiceDependenciesStoreModule().getDependencies(ResolveSduiRouteIdentityModuleResult.appPage)),
							debugName = `SduiFeatureEntryPoint-{Key}`,
							localAnalyticsData = ResolveSduiRouteIdentityModuleResult.localAnalyticsData
						}
					end
				end))),
				displayed = function(p4)
					-- upvalues: Computed (copy)
					local ComputedResult = Computed(p4)
					
					return if ComputedResult then ComputedResult.fields else nil
				end,
				status = function(p4)
					-- upvalues: p3 (copy), SduiFeatureStoreModule (copy), p1 (upval)
					local FieldsResult = p3.fields(p4)
					
					return if FieldsResult == nil then nil else SduiFeatureStoreModule.status(p1.keyOf(FieldsResult, p4 or false))(p4)
				end
			})
		end
	})
end