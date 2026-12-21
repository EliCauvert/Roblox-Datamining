local Parent = script:FindFirstAncestor("SduiPage").Parent
local GetRuntimeHostFunction = require(Parent.Host.RuntimeHost).getRuntimeHost
local CommitPageSessionModule = require(Parent.PageRuntime.commitPageSession)
local CodecsModule = require(Parent.HttpClient.codecs)
local InjectMrRouterHeadersFunction = require(Parent.HttpClient.mrRouterHeaders).injectMrRouterHeaders
local SduiRequestUrlFunction = require(Parent.HttpClient.buildRequest).sduiRequestUrl
local TypedCryoModule = require(Parent.TypedCryo.TypedCryo)
local SduiErrorsModule = require(Parent.SduiBuilder.SduiErrors)
local DecodeSduiResponseModule = require(Parent.SduiBuilder.Response.decodeSduiResponse)
local GetSduiClientPageScopeModule = require(Parent.SduiBuilder.getSduiClientPageScope)
local GetSduiLoadTimerFunction = require(Parent.SduiBuilder.lazySduiModules).getSduiLoadTimer
local GetSduiLoggerFunction = require(Parent.SduiBuilder.lazySduiModules).getSduiLogger
local GetSduiPageAnalyticsFunction = require(Parent.SduiBuilder.lazySduiModules).getSduiPageAnalytics
local GetSduiParseHelpersFunction = require(Parent.SduiBuilder.lazySduiModules).getSduiParseHelpers
local GetSduiProtobufResponseHelpersFunction = require(Parent.SduiBuilder.lazySduiModules).getSduiProtobufResponseHelpers
local GetSduiRetryPolicyFunction = require(Parent.SduiBuilder.lazySduiModules).getSduiRetryPolicy
local HandleSduiApiResponseModule = require(Parent.SduiBuilder.Response.handleSduiApiResponse)
local ResolveSduiCacheEntryModule = require(Parent.SduiBuilder.Response.resolveSduiCacheEntry)
local HostFlagsModule = require(Parent.PlatformFlags.hostFlags)
local ReadHostFlagsModule = require(Parent.PageRuntime.readHostFlags)
local CreateSduiStreamingResponseHandlerModule = require(script.Parent.Streaming.createSduiStreamingResponseHandler)
local SduiLoadTimerModule = require(script.Parent.sduiLoadTimer)
local SduiProtoModule = require(script.Parent.sduiProto)
local SduiRequestSourcesModule = require(script.Parent.sduiRequestSources)
local InputDataHooksModule = require(script.Parent.inputDataHooks)
local SendSduiSettledTelemetryModule = require(script.Parent.sendSduiSettledTelemetry)
local GetSduiRequestEndpointForCountersModule = require(script.Parent.getSduiRequestEndpointForCounters)
local GetSduiDefinitionModule = require(script.Parent.getSduiDefinition)
local AddSduiProtocolFieldsModule = require(script.Parent.addSduiProtocolFields)
local BuildPageRequestModule = require(Parent.PageRuntime.buildPageRequest)
local CreateSduiRouteInfoModule = require(script.Parent.createSduiRouteInfo)
local ProcessClientHintsModule = require(script.Parent.processClientHints)
local ResolveDataKeyModule = require(script.Parent.resolveDataKey)
local ResolveRootEntryModule = require(script.Parent.resolveRootEntry)
local DeriveSduiDataModule = require(script.Parent.deriveSduiData)
local SduiTemplateRequestModule = require(script.Parent.sduiTemplateRequest)
local GetSduiTemplateStoreModule = require(Parent.SduiBuilder.getSduiTemplateStore)
local TemplateLocaleModule = require(Parent.SduiBuilder.templateLocale)
local ResolveSduiRouteIdentityModule = require(script.Parent.resolveSduiRouteIdentity)
local Tbl = {}
table.freeze(Tbl)
local BodyDecoderFunction = SduiProtoModule.bodyDecoder
local ResolvePackageFunction = SduiProtoModule.resolvePackage
local Frozen = table.freeze({})

return function(p1, p2, p3, p4)
	-- upvalues: GetSduiDefinitionModule (copy), ResolveDataKeyModule (copy), ResolveSduiRouteIdentityModule (copy), GetSduiClientPageScopeModule (copy), CreateSduiRouteInfoModule (copy), SduiRequestSourcesModule (copy), Frozen (copy), SduiTemplateRequestModule (copy), ReadHostFlagsModule (copy), GetRuntimeHostFunction (copy), BuildPageRequestModule (copy), AddSduiProtocolFieldsModule (copy), GetSduiLoggerFunction (copy), SduiErrorsModule (copy), GetSduiParseHelpersFunction (copy), CommitPageSessionModule (copy), SduiRequestUrlFunction (copy), GetSduiRequestEndpointForCountersModule (copy), GetSduiPageAnalyticsFunction (copy), GetSduiLoadTimerFunction (copy), SduiLoadTimerModule (copy), GetSduiRetryPolicyFunction (copy), ResolvePackageFunction (copy), DecodeSduiResponseModule (copy), BodyDecoderFunction (copy), TemplateLocaleModule (copy), HostFlagsModule (copy), InjectMrRouterHeadersFunction (copy), CreateSduiStreamingResponseHandlerModule (copy), Tbl (copy), DeriveSduiDataModule (copy), GetSduiTemplateStoreModule (copy), InputDataHooksModule (copy), HandleSduiApiResponseModule (copy), GetSduiProtobufResponseHelpersFunction (copy), TypedCryoModule (copy), ProcessClientHintsModule (copy), ResolveSduiCacheEntryModule (copy), ResolveRootEntryModule (copy), SendSduiSettledTelemetryModule (copy), CodecsModule (copy)
	local SduiDefinitionModule = GetSduiDefinitionModule(p1)
	assert(SduiDefinitionModule, `page {p1.name}: an sdui adapter needs the definition's "sduiPage" block`)
	local Data = p1.data
	
	if Data == nil and (SduiDefinitionModule.derivedFrom ~= nil or SduiDefinitionModule.noData == true) then
		return require(script.Parent.createNoRequestSduiAdapter)(p1, SduiDefinitionModule, p2, p3, p4)
	end
	assert(Data, `page {p1.name}: an sdui adapter needs the definition's "data.request"`)
	local SurfaceKey = SduiDefinitionModule.surfaceKey
	local ResolveDataKeyModuleResult = if p2 and p2.dataKey then ResolveDataKeyModule(p2, p3, p1) else nil
	local ResolveSduiRouteIdentityModuleResult = ResolveSduiRouteIdentityModule(SduiDefinitionModule, p3, ResolveDataKeyModuleResult or SduiDefinitionModule.configKey)
	local ConfigKey = ResolveSduiRouteIdentityModuleResult.configKey
	local SduiClientPageScopeModule = GetSduiClientPageScopeModule(ConfigKey)
	
	local function createSduiRouteInfo(p5, p6)
		-- upvalues: CreateSduiRouteInfoModule (upval), ResolveSduiRouteIdentityModuleResult (copy), p4 (copy)
		return CreateSduiRouteInfoModule(ResolveSduiRouteIdentityModuleResult, p5, p6, p4)
	end
	
	local P2 = p3 or table.freeze({})
	local SduiRequestSourcesModuleResult = SduiRequestSourcesModule(SurfaceKey)
	local Merge = if p2 then p2.merge else nil
	local v1 = if Merge then function(List, p5, p6)
		-- upvalues: Merge (copy)
		local MergeEntry = Merge[table.concat(List, ".")]
		
		return if MergeEntry then MergeEntry(p5, p6) else nil
	end else nil
	local RequestOptions = p1.requestOptions or Frozen
	local Request = Data.request
	local IsJson = Request.encoding == "json"
	local config = {
		pagination = Request.pagination,
		enableTemplateCache = SduiDefinitionModule.enableTemplateCache,
		clientCapabilities = SduiDefinitionModule.clientCapabilities,
		bodyForm = if IsJson and SduiDefinitionModule.proto.request == nil then "protoJson" else "message"
	}
	local Templates = SduiDefinitionModule.templates
	
	local function parseTemplates(p5)
		-- upvalues: SduiTemplateRequestModule (upval), Templates (copy)
		return SduiTemplateRequestModule.parseForDisplayLocation(p5, if Templates then Templates.displayLocation else "")
	end
	
	local config1 = {
		routeParameters = P2,
		flags = ReadHostFlagsModule,
		systemInfo = SduiRequestSourcesModuleResult.systemInfo,
		readScopeField = function(p5)
			-- upvalues: GetSduiClientPageScopeModule (upval), SduiDefinitionModule (copy), ConfigKey (copy)
			local GetResult = GetSduiClientPageScopeModule(SduiDefinitionModule.inheritedScopeKey or ConfigKey).get(p5)
			
			return if typeof(GetResult) == "table" then GetResult else nil
		end,
		ownedFields = if p2 then p2.requestFields else nil,
		popPrefetchSessionId = function(p5)
			-- upvalues: GetRuntimeHostFunction (upval)
			return GetRuntimeHostFunction().prefetch.popPendingSessionId(p5)
		end
	}
	
	local function _(p5, p6)
		-- upvalues: Templates (copy), SduiTemplateRequestModule (upval), SurfaceKey (copy), BuildPageRequestModule (upval), RequestOptions (copy), config1 (copy), AddSduiProtocolFieldsModule (upval), config (copy), SduiRequestSourcesModuleResult (copy)
		if Templates then
			return SduiTemplateRequestModule.buildFields(SurfaceKey, Templates.displayLocation), nil
		else
			local PageRequestModule = BuildPageRequestModule(RequestOptions, config1, p5)
			
			return AddSduiProtocolFieldsModule.addSduiProtocolFields(config, SduiRequestSourcesModuleResult, PageRequestModule.fields, p6), PageRequestModule.sessionId
		end
	end
	
	local Flag = false
	local v2 = nil
	local v3 = nil
	local v4 = nil
	local CurrentResult = nil
	local self = setmetatable({}, { __mode = "k" })
	local GetResult = nil
	
	local function reportHookError(p5, p6)
		-- upvalues: GetSduiLoggerFunction (upval), SduiErrorsModule (upval), SurfaceKey (copy), GetSduiParseHelpersFunction (upval)
		GetSduiLoggerFunction().reportError(SduiErrorsModule.SduiErrorType.CodeError, {
			message = `{p5} errored for {SurfaceKey}: {GetSduiParseHelpersFunction().stringifyValue(p6)}`,
			name = SurfaceKey
		}, SurfaceKey)
	end
	
	local _ = function()
		-- upvalues: Templates (copy), CommitPageSessionModule (upval), RequestOptions (copy), v2 (ref), GetResult (ref), reportHookError (copy)
		if not Templates then
			CommitPageSessionModule(RequestOptions.session, v2, GetResult, function(p7)
				-- upvalues: reportHookError (upval)
				reportHookError("session commit", p7)
			end)
			
			return
		end
	end
	
	local OnResponse = if p2 then p2.onResponse else nil
	
	local _ = function()
		-- upvalues: v3 (ref), v4 (ref), OnResponse (copy), P2 (copy), reportHookError (copy)
		local v5 = v3
		local v6 = v4
		
		if OnResponse == nil or v5 == nil or v6 == nil then return end
		local Success, Result = pcall(OnResponse, v5, v6, P2)
		
		if not Success then
			reportHookError("onResponse", Result)
		end
	end
	
	local Pagination = Request.pagination
	local BuildNextPageUrl: ((any) -> any)? = nil
	local BuildNextPagePostBody: ((any) -> any)? = nil
	
	if Pagination then
		BuildNextPageUrl = function(p7)
			-- upvalues: AddSduiProtocolFieldsModule (upval), Pagination (copy), SduiRequestUrlFunction (upval), Request (copy)
			return if AddSduiProtocolFieldsModule.readNextPageToken(p7, Pagination.token) == nil then nil else SduiRequestUrlFunction(Request)
		end
		
		BuildNextPagePostBody = function(p7)
			-- upvalues: AddSduiProtocolFieldsModule (upval), Pagination (copy), Templates (copy), SduiTemplateRequestModule (upval), SurfaceKey (copy), BuildPageRequestModule (upval), RequestOptions (copy), config1 (copy), config (copy), SduiRequestSourcesModuleResult (copy)
			local NextPageToken = AddSduiProtocolFieldsModule.readNextPageToken(p7, Pagination.token)
			
			if NextPageToken == nil then
				return nil
			end
			local config2 = { cause = "loadMore", refresh = false, nextPage = true }
			
			if Templates then
				return (SduiTemplateRequestModule.buildFields(SurfaceKey, Templates.displayLocation))
			else
				local PageRequestModule = BuildPageRequestModule(RequestOptions, config1, config2)
				local _ = PageRequestModule.sessionId
				
				return (AddSduiProtocolFieldsModule.addSduiProtocolFields(config, SduiRequestSourcesModuleResult, PageRequestModule.fields, NextPageToken))
			end
		end
	end
	local IsJson1 = Request.responseEncoding == "json"
	local IsIsStreaming = Request.isStreaming == true
	local SduiRequestUrlResult = SduiRequestUrlFunction(Request)
	local SduiRequestEndpointForCountersModule = GetSduiRequestEndpointForCountersModule(SduiRequestUrlResult)
	local Replaced = string.gsub(Request.path, "^/", "")
	local SduiRequestEndpointForCountersModule1 = SduiRequestEndpointForCountersModule
	local SduiPageAnalytics = GetSduiPageAnalyticsFunction()
	local Route = p1.route
	local SduiRequestStatus = GetSduiLoadTimerFunction().SduiRequestStatus
	local Timer = nil
	local v5 = nil
	local PresentResult = SduiLoadTimerModule.present(function()
		-- upvalues: v5 (ref)
		return v5
	end)
	local ResolveResult = GetSduiRetryPolicyFunction().resolve(nil)
	
	if ResolveResult then
		function ResolveResult.onRetry(p7)
			-- upvalues: SduiPageAnalytics (copy), SurfaceKey (copy), Route (copy), SduiRequestEndpointForCountersModule1 (ref)
			SduiPageAnalytics.sendRequestRetryCounter(SurfaceKey, Route, SduiRequestEndpointForCountersModule1, p7)
		end
	end
	local v6 = nil
	local v7 = nil
	
	local function resolveMessages()
		-- upvalues: v6 (ref), ResolvePackageFunction (upval), SduiDefinitionModule (copy), v7 (ref)
		if v6 == nil then
			local ResolvePackageResult = ResolvePackageFunction(SduiDefinitionModule.proto.package)
			v6 = ResolvePackageResult[SduiDefinitionModule.proto.response]
			assert(v6, `ServiceContractsProto {SduiDefinitionModule.proto.package} has no {SduiDefinitionModule.proto.response}`)
			
			if SduiDefinitionModule.proto.request then
				v7 = ResolvePackageResult[SduiDefinitionModule.proto.request]
				assert(v7, `ServiceContractsProto {SduiDefinitionModule.proto.package} has no {SduiDefinitionModule.proto.request}`)
			end
		end
		return v6, v7
	end
	
	local v8 = nil
	
	local function asRequest(Tbl, p7)
		-- upvalues: IsJson (copy)
		if Tbl == nil then
			return {}
		end
		local Copy = table.clone(Tbl)
		
		if p7 == nil then
			Copy.message = Tbl
			
			return Copy
		elseif IsJson then
			Copy.message = p7.new(Tbl):jsonEncode()
			
			return Copy
		else
			Copy.message = p7.new(Tbl)
			
			return Copy
		end
	end
	
	local function decodeFrame(p7, LoadTimer)
		-- upvalues: resolveMessages (copy), DecodeSduiResponseModule (upval), BodyDecoderFunction (upval), SurfaceKey (copy), ConfigKey (copy)
		return DecodeSduiResponseModule({
			loadTimer = LoadTimer,
			body = buffer.fromstring(p7),
			decodeResponse = BodyDecoderFunction((resolveMessages())),
			surfaceKey = SurfaceKey,
			configCacheKey = ConfigKey
		})
	end
	
	local function encodeItemRequest(Item, p7)
		-- upvalues: self (copy), TemplateLocaleModule (upval), SduiLoadTimerModule (upval), resolveMessages (copy), IsJson (copy), Templates (copy), SduiTemplateRequestModule (upval), SurfaceKey (copy), BuildPageRequestModule (upval), RequestOptions (copy), config1 (copy), AddSduiProtocolFieldsModule (upval), config (copy), SduiRequestSourcesModuleResult (copy), asRequest (copy), HostFlagsModule (upval), InjectMrRouterHeadersFunction (upval)
		self[Item] = TemplateLocaleModule.current()
		local WrapResult = if p7 then SduiLoadTimerModule.wrap(p7) else nil
		
		if WrapResult then
			WrapResult.logUiRequestQueued()
			WrapResult.logUiRequestSent()
		end
		local _, ResolveMessagesResult2 = resolveMessages()
		local AddSduiProtocolFieldsResult = nil
		
		if ResolveMessagesResult2 or IsJson then
			local config2 = {
				cause = "item",
				refresh = false,
				nextPage = false,
				input = Item.input,
				item = Item.key
			}
			
			if Templates then
				AddSduiProtocolFieldsResult = SduiTemplateRequestModule.buildFields(SurfaceKey, Templates.displayLocation)
			else
				local PageRequestModule = BuildPageRequestModule(RequestOptions, config1, config2)
				AddSduiProtocolFieldsResult = AddSduiProtocolFieldsModule.addSduiProtocolFields(config, SduiRequestSourcesModuleResult, PageRequestModule.fields, nil)
				local _ = PageRequestModule.sessionId
			end
		end
		return {
			request = asRequest(AddSduiProtocolFieldsResult, ResolveMessagesResult2),
			headers = if HostFlagsModule().FFlagSduiMrRouterHeaders then InjectMrRouterHeadersFunction({}) else nil
		}
	end
	
	local function encodeRequest(_, p7, p8, p9)
		-- upvalues: encodeItemRequest (copy), SduiRequestEndpointForCountersModule1 (ref), SduiRequestEndpointForCountersModule (copy), CurrentResult (ref), TemplateLocaleModule (upval), SduiLoadTimerModule (upval), Timer (ref), resolveMessages (copy), IsJson (copy), Flag (ref), v2 (ref), v3 (ref), v4 (ref), Templates (copy), SduiTemplateRequestModule (upval), SurfaceKey (copy), BuildPageRequestModule (upval), RequestOptions (copy), config1 (copy), AddSduiProtocolFieldsModule (upval), config (copy), SduiRequestSourcesModuleResult (copy), GetResult (ref), v8 (ref), IsIsStreaming (copy), CreateSduiStreamingResponseHandlerModule (upval), ConfigKey (copy), decodeFrame (copy), asRequest (copy), HostFlagsModule (upval), InjectMrRouterHeadersFunction (upval)
		if p9 and p9.item then
			return (encodeItemRequest(p9.item, p8))
		end
		local Payload = if p7 then p7.payload else nil
		SduiRequestEndpointForCountersModule1 = SduiRequestEndpointForCountersModule
		CurrentResult = TemplateLocaleModule.current()
		local WrapResult = if p8 then SduiLoadTimerModule.wrap(p8) else nil
		
		if WrapResult then
			WrapResult.logUiRequestQueued()
			WrapResult.logUiRequestSent()
		end
		Timer = WrapResult
		local _, ResolveMessagesResult2 = resolveMessages()
		local HasResolveMessagesResult = ResolveMessagesResult2 ~= nil or IsJson
		local PostBody = nil
		
		if Payload == nil then
			Flag = false
			v2 = nil
			v3 = nil
			v4 = nil
		end
		if HasResolveMessagesResult and Payload and Payload.postBody then
			PostBody = Payload.postBody
		elseif HasResolveMessagesResult then
			local config2 = {
				nextPage = false,
				cause = p9 and p9.cause or "mount",
				refresh = p9 ~= nil and p9.refresh,
				input = if p9 then p9.input else nil
			}
			local Fields = nil
			local SessionId = nil
			
			if Templates then
				Fields = SduiTemplateRequestModule.buildFields(SurfaceKey, Templates.displayLocation)
				SessionId = nil
			else
				local PageRequestModule = BuildPageRequestModule(RequestOptions, config1, config2)
				Fields = AddSduiProtocolFieldsModule.addSduiProtocolFields(config, SduiRequestSourcesModuleResult, PageRequestModule.fields, nil)
				SessionId = PageRequestModule.sessionId
			end
			local Session = RequestOptions.session
			GetResult = if Templates and Session then Session.getStore().get() else SessionId
			v4 = Fields
			PostBody = Fields
		end
		local t = {}
		local v9 = v8
		
		if v9 then
			v9.isDone = true
		end
		v8 = nil
		local v10 = nil
		
		if IsIsStreaming and p9 then
			local PublishFunction = p9.publish
			local Stream = nil
			Stream = {
				isDone = false,
				timer = WrapResult,
				shouldMergeIntoPreviousResponse = not p9.refresh and nil,
				handler = CreateSduiStreamingResponseHandlerModule({
					configKey = ConfigKey,
					loadTimer = {
						logUiStreamChunkReceived = function()
							-- upvalues: Stream (ref)
							if Stream.timer and not Stream.isDone then
								Stream.timer.logUiStreamChunkReceived()
							end
						end
					},
					processFrame = function(p10)
						-- upvalues: Stream (ref), decodeFrame (upval), PublishFunction (copy)
						if Stream.isDone then
							return true, nil
						end
						local Success, Result = pcall(decodeFrame, p10, Stream.timer)
						
						if Success then
							return PublishFunction({ streamFrame = Result, stream = Stream })
						else
							return false, Result
						end
					end
				})
			}
			v10 = Stream
			v8 = Stream
		end
		return {
			request = asRequest(PostBody, ResolveMessagesResult2),
			onMessage = if v10 then v10.handler.handleChunk else nil,
			headers = if HostFlagsModule().FFlagSduiMrRouterHeaders then InjectMrRouterHeadersFunction(t) else nil
		}
	end
	
	local function decode(Body, _, p7)
		-- upvalues: resolveMessages (copy), SduiLoadTimerModule (upval), SduiRequestStatus (copy), DecodeSduiResponseModule (upval), IsJson1 (copy), BodyDecoderFunction (upval), SurfaceKey (copy), ConfigKey (copy), Timer (ref), v8 (ref), Tbl (upval), GetSduiLoggerFunction (upval), SduiErrorsModule (upval), GetSduiParseHelpersFunction (upval)
		local ResolveMessagesResult = resolveMessages()
		
		if p7 then
			local WrapResult = if p7.timer then SduiLoadTimerModule.wrap(p7.timer) else nil
			
			if WrapResult then
				WrapResult.logUiResponseReceived()
				WrapResult.updateRequestStatus(SduiRequestStatus.LoadedFromNetwork)
			end
			return DecodeSduiResponseModule({
				loadTimer = WrapResult,
				body = Body,
				decodeResponse = if IsJson1 then function(p8)
					-- upvalues: ResolveMessagesResult (copy)
					return ResolveMessagesResult.jsonDecode(p8)
				end else BodyDecoderFunction(ResolveMessagesResult),
				surfaceKey = SurfaceKey,
				configCacheKey = ConfigKey
			})
		else
			local LoadTimer = Timer
			
			if LoadTimer then
				LoadTimer.logUiResponseReceived()
				LoadTimer.updateRequestStatus(SduiRequestStatus.LoadedFromNetwork)
			end
			local v9 = v8
			
			if v9 then
				local FinalizeResult = v9.handler.finalize(Body)
				v9.isDone = true
				v8 = nil
				
				if FinalizeResult.isOk then
					return Tbl
				end
				GetSduiLoggerFunction().reportError(SduiErrorsModule.SduiErrorType.FailedToFetchPage, {
					message = GetSduiParseHelpersFunction().stringifyValue(FinalizeResult.value),
					name = SurfaceKey
				}, SurfaceKey)
				
				if LoadTimer then
					LoadTimer.updateRequestStatus(SduiRequestStatus.FailedToLoad)
				end
				error(FinalizeResult.value, 0)
			end
			return DecodeSduiResponseModule({
				loadTimer = LoadTimer,
				body = Body,
				decodeResponse = if IsJson1 then function(p8)
					-- upvalues: ResolveMessagesResult (copy)
					return ResolveMessagesResult.jsonDecode(p8)
				end else BodyDecoderFunction(ResolveMessagesResult),
				surfaceKey = SurfaceKey,
				configCacheKey = ConfigKey
			})
		end
	end
	
	local DataRequest = SduiDefinitionModule.dataRequest
	local DerivedFrom = SduiDefinitionModule.derivedFrom
	local HasDataRequest: boolean = DataRequest ~= nil or DerivedFrom ~= nil or SduiDefinitionModule.noData == true
	local BuildEntry = if p2 then p2.buildEntry else nil
	local OnEntryFailed = if p2 then p2.onEntryFailed else nil
	local v9 = nil
	local v10 = if DataRequest then require(script.Parent.createDataRequestSource)(DataRequest, ConfigKey, p2, P2, RequestOptions, function(p7)
		-- upvalues: reportHookError (copy)
		reportHookError("session commit", p7)
	end, function(p7, p8)
		-- upvalues: DataRequest (copy), SduiPageAnalytics (copy), SurfaceKey (copy), Route (copy), GetSduiRequestEndpointForCountersModule (upval), SduiRequestUrlFunction (upval)
		local Data = DataRequest.data
		
		if Data then
			SduiPageAnalytics.sendRequestOutcomeCounter(SurfaceKey, Route, GetSduiRequestEndpointForCountersModule(SduiRequestUrlFunction(Data.request)), if p7 then "success" else "failure", p8, nil)
		end
	end) else nil
	local DeriveSduiDataModuleResult = if DerivedFrom then DeriveSduiDataModule(DerivedFrom, function()
		-- upvalues: v9 (ref)
		v9 = "data"
	end) else nil
	
	local function readData(p7)
		-- upvalues: v10 (copy), DeriveSduiDataModuleResult (copy)
		return if v10 then v10.read(p7) elseif DeriveSduiDataModuleResult then DeriveSduiDataModuleResult.readData(p7) else nil
	end
	
	local function buildEntries(_)
		-- upvalues: BuildEntry (copy), readData (copy), P2 (copy), reportHookError (copy), v9 (ref), SurfaceKey (copy)
		local v11 = true
		local v12 = nil
		
		if BuildEntry then
			v11, v154 = pcall(BuildEntry, readData, P2)
		end
		if not v11 then
			reportHookError("buildEntry", v12)
		end
		if not v11 or v12 == nil then
			v9 = "entry"
			error(`{SurfaceKey}: buildEntry built no entry`, 0)
		end
		return {
			{
				robloxComponentType = v12.robloxComponentType,
				identifier = v12.identifier,
				componentInputData = v12.componentInputData,
				componentInputDataGetter = v12.componentInputDataGetter
			}
		}
	end
	
	local self1 = setmetatable({}, { __mode = "k" })
	local SurfaceRevision = GetSduiTemplateStoreModule().getSurfaceRevision(SurfaceKey)
	local Flag1 = false
	
	local function rebuildStale(Key, List, Revision)
		-- upvalues: InputDataHooksModule (upval), HandleSduiApiResponseModule (upval), SurfaceKey (copy), ConfigKey (copy), GetSduiProtobufResponseHelpersFunction (upval), Templates (copy), parseTemplates (copy), HasDataRequest (copy), buildEntries (copy), createSduiRouteInfo (copy), SduiDefinitionModule (copy), GetSduiLoggerFunction (upval), SduiErrorsModule (upval), SduiRequestUrlResult (copy), GetSduiParseHelpersFunction (upval), TypedCryoModule (upval), self1 (copy)
		local Responses = {}
		local t = {}
		
		for i, value in List do
			if value.revision ~= Revision and Key.entries[i] ~= nil and not t[value.response] then
				t[value.response] = true
				table.insert(Responses, value.response)
			end
		end
		if #Responses == 0 then
			return nil
		end
		local Copy = table.clone(Key.inputData)
		local InputDataHooksModuleResult, InputDataHooksModuleResult2 = InputDataHooksModule(Copy)
		local Copy1 = table.clone(Key.entries)
		local t1 = {}
		local Flag = false
		
		for i1, value1 in List do
			if Copy1[i1] ~= nil then
				t1[i1] = if t[value1.response] then { response = value1.response, revision = Revision } else value1
			end
		end
		for _, respons in Responses do
			local Success, Result = pcall(function()
				-- upvalues: HandleSduiApiResponseModule (upval), respons (copy), SurfaceKey (upval), ConfigKey (upval), GetSduiProtobufResponseHelpersFunction (upval), Templates (upval), parseTemplates (upval), HasDataRequest (upval), buildEntries (upval), InputDataHooksModuleResult (copy), InputDataHooksModuleResult2 (copy), createSduiRouteInfo (upval), SduiDefinitionModule (upval)
				return HandleSduiApiResponseModule(respons, {
					allowNoConfigsBuilt = true,
					isRebuild = true,
					surfaceKey = SurfaceKey,
					configCacheKey = ConfigKey,
					parseHydrationDataFromResponse = GetSduiProtobufResponseHelpersFunction().parseHydrationDataFromResponse,
					parseTemplateEntriesFromResponse = if Templates then parseTemplates else GetSduiProtobufResponseHelpersFunction().parseTemplateEntriesFromResponse,
					parsePageEntriesFromResponse = if HasDataRequest then buildEntries else GetSduiProtobufResponseHelpersFunction().parsePageEntriesFromResponse,
					parseLocalizedLiteralsFromResponse = GetSduiProtobufResponseHelpersFunction().parseLocalizedLiteralsFromResponse,
					getInputDataSignalsForRequest = InputDataHooksModuleResult,
					setInputDataSignalsForRequest = InputDataHooksModuleResult2,
					createSduiRouteInfo = createSduiRouteInfo,
					enableTemplateCache = SduiDefinitionModule.enableTemplateCache,
					isTemplateApiResponse = Templates ~= nil
				})
			end)
			
			if not Success then
				GetSduiLoggerFunction().reportError(SduiErrorsModule.SduiErrorType.FailedToBuildClientBindingConfig, {
					message = `rebuild errored for {SduiRequestUrlResult}: {GetSduiParseHelpersFunction().stringifyValue(Result)}`,
					name = SurfaceKey
				}, SurfaceKey)
				continue
			end
			for i2, value2 in Result do
				local Entry = List[i2]
				local Entry1 = Copy1[i2]
				
				if Entry ~= nil and Entry.response == respons and Entry1 ~= nil and value2.config ~= nil then
					Flag = true
					Copy1[i2] = TypedCryoModule.Dictionary.join(Entry1, {
						config = value2.config,
						dataUpdatedTimestamp = value2.dataUpdatedTimestamp,
						dataVersion = value2.dataVersion
					})
				end
			end
		end
		if Flag then
			local config = {
				entries = Copy1,
				inputData = Copy,
				loadTimer = Key.loadTimer,
				pageScope = Key.pageScope
			}
			self1[config] = t1
			
			return config
		else
			self1[Key] = t1
			
			return nil
		end
	end
	
	local function applyResponse(p7, p8, p9, p10, IsStoredCopy)
		-- upvalues: Tbl (upval), InputDataHooksModule (upval), Flag1 (ref), HandleSduiApiResponseModule (upval), SurfaceKey (copy), ConfigKey (copy), GetSduiProtobufResponseHelpersFunction (upval), Templates (copy), parseTemplates (copy), HasDataRequest (copy), buildEntries (copy), BuildNextPageUrl (ref), BuildNextPagePostBody (ref), SduiDefinitionModule (copy), createSduiRouteInfo (copy), ProcessClientHintsModule (upval), v1 (ref), CurrentResult (ref), Timer (ref), GetSduiParseHelpersFunction (upval), GetSduiLoggerFunction (upval), SduiErrorsModule (upval), SduiRequestUrlResult (copy), SurfaceRevision (copy), self1 (copy), TypedCryoModule (upval), PresentResult (copy), SduiClientPageScopeModule (copy), rebuildStale (copy)
		if p7 == Tbl then
			return p8
		end
		local Stream = if type(p7) == "table" and p7.streamFrame ~= nil then p7.stream else nil
		local HasStream = Stream ~= nil
		local StreamFrame = if Stream then p7.streamFrame else p7
		local Entries = if p8 then p8.entries else {}
		local Copy = if p8 then table.clone(p8.inputData) else {}
		local InputDataHooksModuleResult, InputDataHooksModuleResult2 = InputDataHooksModule(Copy)
		local NoShouldMergeIntoPreviousResponse = if p10 then true elseif Stream then Stream.shouldMergeIntoPreviousResponse == nil or Stream.shouldMergeIntoPreviousResponse else nil
		Flag1 = true
		local Success, Result = pcall(function()
			-- upvalues: HandleSduiApiResponseModule (upval), StreamFrame (copy), SurfaceKey (upval), ConfigKey (upval), GetSduiProtobufResponseHelpersFunction (upval), Templates (upval), parseTemplates (upval), HasDataRequest (upval), buildEntries (upval), InputDataHooksModuleResult (copy), InputDataHooksModuleResult2 (copy), BuildNextPageUrl (upval), BuildNextPagePostBody (upval), NoShouldMergeIntoPreviousResponse (copy), IsStoredCopy (copy), p9 (copy), SduiDefinitionModule (upval), createSduiRouteInfo (upval), ProcessClientHintsModule (upval), p10 (copy), v1 (upval), CurrentResult (upval), Stream (copy), Timer (upval)
			return HandleSduiApiResponseModule(StreamFrame, {
				surfaceKey = SurfaceKey,
				configCacheKey = ConfigKey,
				parseHydrationDataFromResponse = GetSduiProtobufResponseHelpersFunction().parseHydrationDataFromResponse,
				parseTemplateEntriesFromResponse = if Templates then parseTemplates else GetSduiProtobufResponseHelpersFunction().parseTemplateEntriesFromResponse,
				parsePageEntriesFromResponse = if HasDataRequest then buildEntries else GetSduiProtobufResponseHelpersFunction().parsePageEntriesFromResponse,
				parseLocalizedLiteralsFromResponse = GetSduiProtobufResponseHelpersFunction().parseLocalizedLiteralsFromResponse,
				getInputDataSignalsForRequest = InputDataHooksModuleResult,
				setInputDataSignalsForRequest = InputDataHooksModuleResult2,
				buildNextPageUrl = BuildNextPageUrl,
				buildNextPagePostBody = BuildNextPagePostBody,
				enableInputDataMerge = NoShouldMergeIntoPreviousResponse,
				isStoredCopy = IsStoredCopy,
				paginateResponse = p9 ~= nil,
				allowNoConfigsBuilt = SduiDefinitionModule.allowNoConfigsBuilt,
				createSduiRouteInfo = createSduiRouteInfo,
				processClientHints = ProcessClientHintsModule,
				mergeStrategy = if p10 then p10.resolve else v1,
				cacheSingleEntryWithIdentifier = SduiDefinitionModule.cacheSingleEntryWithIdentifier,
				enableTemplateCache = SduiDefinitionModule.enableTemplateCache,
				isTemplateApiResponse = Templates ~= nil,
				requestLocale = if p10 then p10.locale else CurrentResult,
				loadTimer = if p10 then p10.timer elseif Stream then Stream.timer else Timer
			})
		end)
		Flag1 = false
		
		if not Success and HasStream then
			error(Result, 0)
		end
		if not Success then
			GetSduiLoggerFunction().reportError(SduiErrorsModule.SduiErrorType.FailedToFetchPage, {
				message = `handleSduiApiResponse not successful for {SduiRequestUrlResult} err {GetSduiParseHelpersFunction().stringifyValue(Result)}`,
				name = SurfaceKey
			}, SurfaceKey)
			error(Result, 0)
		end
		if Stream then
			Stream.shouldMergeIntoPreviousResponse = nil
		end
		local SurfaceRevisionResult = SurfaceRevision(false)
		local SelfEntry = if p8 then self1[p8] else nil
		local Copy1 = if SelfEntry then table.clone(SelfEntry) else {}
		local JoinResults = {}
		
		if p10 then
			for i, value in Result do
				if Entries[i] == nil then
					JoinResults[i] = value
					
					if value.config ~= nil then
						Copy1[i] = { response = StreamFrame, revision = SurfaceRevisionResult }
					end
				end
			end
			local config = {
				entries = TypedCryoModule.Dictionary.join(JoinResults, Entries),
				inputData = Copy,
				loadTimer = PresentResult,
				pageScope = SduiClientPageScopeModule
			}
			self1[config] = Copy1
			
			return rebuildStale(config, Copy1, SurfaceRevisionResult) or config
		else
			for i1, value1 in Result do
				local Entry = Entries[i1]
				JoinResults[i1] = if Entry then TypedCryoModule.Dictionary.join(Entry, value1) else value1
				
				if value1.config ~= nil then
					Copy1[i1] = { response = StreamFrame, revision = SurfaceRevisionResult }
				end
			end
			local config = {
				entries = TypedCryoModule.Dictionary.join(Entries, JoinResults),
				inputData = Copy,
				loadTimer = PresentResult,
				pageScope = SduiClientPageScopeModule
			}
			self1[config] = Copy1
			
			return rebuildStale(config, Copy1, SurfaceRevisionResult) or config
		end
	end
	
	local ResponseOptions = p1.responseOptions
	local ItemRefresh = if ResponseOptions then ResponseOptions.itemRefresh else nil
	
	local _ = function(p11)
		-- upvalues: SduiDefinitionModule (copy), ConfigKey (copy), ResolveSduiCacheEntryModule (upval)
		if p11 == nil then
			return nil
		else
			local ResolveSduiCacheEntryModuleResult = ResolveSduiCacheEntryModule(p11.inputData, ConfigKey, if SduiDefinitionModule.contentIdentifier then `{ConfigKey}_{SduiDefinitionModule.contentIdentifier}` else nil)
			
			return if ResolveSduiCacheEntryModuleResult then ResolveSduiCacheEntryModuleResult.get(false) else nil
		end
	end
	
	local _ = function(p11, p12): boolean
		-- upvalues: SduiDefinitionModule (copy), ConfigKey (copy), ResolveSduiCacheEntryModule (upval), ItemRefresh (copy)
		local GetResult = nil
		if p11 == nil then
			GetResult = nil
		else
			local ResolveSduiCacheEntryModuleResult = ResolveSduiCacheEntryModule(p11.inputData, ConfigKey, if SduiDefinitionModule.contentIdentifier then `{ConfigKey}_{SduiDefinitionModule.contentIdentifier}` else nil)
			GetResult = if ResolveSduiCacheEntryModuleResult then ResolveSduiCacheEntryModuleResult.get(false) else nil
		end
		local GetResultEntry = if GetResult and ItemRefresh then GetResult[ItemRefresh.entries] else nil
		
		return type(GetResultEntry) == "table" and GetResultEntry[p12] ~= nil
	end
	
	local function beginItem(p11, p12)
		-- upvalues: ItemRefresh (copy), SduiDefinitionModule (copy), ConfigKey (copy), ResolveSduiCacheEntryModule (upval), ResolveRootEntryModule (upval)
		if ItemRefresh ~= nil then
			local Key = p11.key
			local GetResult = nil
			
			if p12 == nil then
				GetResult = nil
			else
				local ResolveSduiCacheEntryModuleResult = ResolveSduiCacheEntryModule(p12.inputData, ConfigKey, if SduiDefinitionModule.contentIdentifier then `{ConfigKey}_{SduiDefinitionModule.contentIdentifier}` else nil)
				GetResult = if ResolveSduiCacheEntryModuleResult then ResolveSduiCacheEntryModuleResult.get(false) else nil
			end
			local GetResultEntry = if GetResult and ItemRefresh then GetResult[ItemRefresh.entries] else nil
			
			if type(GetResultEntry) == "table" and GetResultEntry[Key] ~= nil then
				local ResolveRootEntryModuleResult = ResolveRootEntryModule(SduiDefinitionModule.contentIdentifier, p12, ConfigKey)
				local DataVersion = if ResolveRootEntryModuleResult then ResolveRootEntryModuleResult.dataVersion else nil
				
				return function(p13): boolean
					-- upvalues: ResolveRootEntryModule (upval), SduiDefinitionModule (upval), ConfigKey (upval), DataVersion (copy), p11 (copy), ResolveSduiCacheEntryModule (upval), ItemRefresh (upval)
					local ResolveRootEntryModuleResult = ResolveRootEntryModule(SduiDefinitionModule.contentIdentifier, p13, ConfigKey)
					local Flag = false
					
					if ResolveRootEntryModuleResult ~= nil then
						Flag = false
						
						if ResolveRootEntryModuleResult.dataVersion == DataVersion then
							local Key = p11.key
							local GetResult = nil
							
							if p13 == nil then
								GetResult = nil
							else
								local ResolveSduiCacheEntryModuleResult = ResolveSduiCacheEntryModule(p13.inputData, ConfigKey, if SduiDefinitionModule.contentIdentifier then `{ConfigKey}_{SduiDefinitionModule.contentIdentifier}` else nil)
								GetResult = if ResolveSduiCacheEntryModuleResult then ResolveSduiCacheEntryModuleResult.get(false) else nil
							end
							local GetResultEntry = if GetResult and ItemRefresh then GetResult[ItemRefresh.entries] else nil
							Flag = type(GetResultEntry) == "table" and GetResultEntry[Key] ~= nil
						end
					end
					return Flag
				end
			end
		end
		return nil
	end
	
	local function applyItem(p11, p12, p13)
		-- upvalues: ItemRefresh (copy), applyResponse (copy), SduiLoadTimerModule (upval), self (copy), GetSduiLoggerFunction (upval), SduiErrorsModule (upval), Replaced (copy), SurfaceKey (copy)
		local t = {}
		local Merged = ItemRefresh.merged or {}
		for _, value in Merged do
			t[value] = true
		end
		local Flag = false
		local ApplyResponseResult = applyResponse(p11, p12, nil, {
			resolve = function(Entry, _, _)
				-- upvalues: ItemRefresh (copy), p13 (copy), Flag (ref), t (copy)
				if Entry[1] ~= ItemRefresh.entries then
					return if #Entry == 1 then if t[Entry[1]] then "merge" else "preserve" else nil
				elseif #Entry == 1 then
					return nil
				elseif #Entry == 2 and Entry[2] == p13.key then
					Flag = true
					
					return "replace"
				else
					return "preserve"
				end
			end,
			timer = if p13.timer then SduiLoadTimerModule.wrap(p13.timer) else nil,
			locale = self[p13]
		})
		
		if not Flag and not p13.isOmissionExpected then
			GetSduiLoggerFunction().reportError(SduiErrorsModule.SduiErrorType.InvalidFeedInResponse, {
				message = "Focused response omitted target",
				name = Replaced
			}, SurfaceKey)
		end
		return ApplyResponseResult, Flag
	end
	
	local function sendSettledEvents(p14, p15, Timer, p16)
		-- upvalues: SduiRequestStatus (copy), SendSduiSettledTelemetryModule (upval), SurfaceKey (copy), Route (copy), IsJson1 (copy), ConfigKey (copy)
		local Response = p14.response
		local StatusCode = if Response then Response.statusCode else nil
		
		if Timer and (StatusCode ~= nil and StatusCode >= 400 or not p14.isOk and Response == nil) then
			Timer.updateRequestStatus(SduiRequestStatus.FailedToLoad)
		end
		SendSduiSettledTelemetryModule(SurfaceKey, Route, p15, {
			isOk = p14.isOk,
			response = Response,
			isDropped = p14.isDropped,
			undecodedBody = if IsJson1 or p16 then nil else { name = ConfigKey, timer = Timer }
		})
	end
	
	return table.freeze({
		encoding = "protobuf",
		rebuild = table.freeze({
			revision = GetSduiTemplateStoreModule().getSurfaceRevision(SurfaceKey),
			apply = function(p14)
				-- upvalues: Flag1 (ref), self1 (copy), rebuildStale (copy), SurfaceRevision (copy)
				if Flag1 then
					return nil
				else
					local SelfEntry = self1[p14]
					
					return if SelfEntry then rebuildStale(p14, SelfEntry, SurfaceRevision(false)) else nil
				end
			end
		}),
		encodeRequest = encodeRequest,
		decode = decode,
		apply = function(p14, p15, p16)
			-- upvalues: applyResponse (copy), Tbl (upval), RequestOptions (copy), Flag (ref), v3 (ref), v2 (ref)
			local ApplyResponseResult = applyResponse(p14, p15, p16, nil)
			
			if p16 == nil and p14 ~= Tbl then
				local Session = RequestOptions.session
				local Commit = if Session then Session.commit else nil
				local HasStreamFrame: boolean = type(p14) == "table" and p14.streamFrame ~= nil
				local StreamFrame = if HasStreamFrame then p14.streamFrame else p14
				local StreamFrameEntry = if Commit then StreamFrame[Commit.requestIdField] else nil
				Flag = true
				
				if not HasStreamFrame then
					v3 = StreamFrame
				end
				if type(StreamFrameEntry) == "string" and StreamFrameEntry ~= "" then
					v2 = StreamFrameEntry
				end
			end
			return ApplyResponseResult
		end,
		snapshot = function(p14)
			-- upvalues: Tbl (upval)
			return if p14 == Tbl then nil elseif type(p14) == "table" and p14.streamFrame ~= nil then p14.streamFrame else p14
		end,
		recover = function(p14)
			-- upvalues: GetSduiLoggerFunction (upval), SduiErrorsModule (upval), SurfaceKey (copy), applyResponse (copy), GetSduiParseHelpersFunction (upval), Timer (ref), SduiLoadTimerModule (upval), SduiRequestStatus (copy)
			local function _(Message)
				-- upvalues: GetSduiLoggerFunction (upval), SduiErrorsModule (upval), SurfaceKey (upval)
				GetSduiLoggerFunction().reportError(SduiErrorsModule.SduiErrorType.FailedToApplyFallbackResponse, { message = Message, name = SurfaceKey }, SurfaceKey)
			end
			
			if type(p14) ~= "table" then
				GetSduiLoggerFunction().reportError(SduiErrorsModule.SduiErrorType.FailedToApplyFallbackResponse, {
					message = "recovery errored: the stored copy is not a response object",
					name = SurfaceKey
				}, SurfaceKey)
				
				return nil
			end
			local Success, Result = pcall(applyResponse, p14, nil, nil, nil, true)
			
			if not Success then
				GetSduiLoggerFunction().reportError(SduiErrorsModule.SduiErrorType.FailedToApplyFallbackResponse, {
					message = `recovery errored: {GetSduiParseHelpersFunction().stringifyValue(Result)}`,
					name = SurfaceKey
				}, SurfaceKey)
				
				return nil
			end
			if Result == nil or next(Result.entries) == nil then
				GetSduiLoggerFunction().reportError(SduiErrorsModule.SduiErrorType.FailedToApplyFallbackResponse, { message = "recovery built no configs", name = SurfaceKey }, SurfaceKey)
				
				return nil
			end
			local Timer1 = Timer
			
			if Timer1 then
				SduiLoadTimerModule.wrap(Timer1.timer).updateRequestStatus(SduiRequestStatus.LoadedFromCache)
			end
			return Result
		end,
		nextPage = function(p14, p15)
			-- upvalues: ResolveSduiCacheEntryModule (upval), ConfigKey (copy)
			local P71 = p15 or {}
			local ResolveSduiCacheEntryModuleResult = ResolveSduiCacheEntryModule(if p14 then p14.entries else nil, ConfigKey, P71.identifier)
			local NextPageUrl = if ResolveSduiCacheEntryModuleResult then ResolveSduiCacheEntryModuleResult.nextPageUrl else nil
			
			if NextPageUrl == nil or NextPageUrl == "" then
				return nil
			else
				local LoadTimer = P71.loadTimer
				
				return {
					payload = {
						postBody = ResolveSduiCacheEntryModuleResult.nextPagePostBody
					},
					timer = if LoadTimer then LoadTimer.timer else nil
				}
			end
		end,
		deriveData = if DeriveSduiDataModuleResult then DeriveSduiDataModuleResult.deriveData else nil,
		applyWith = if v10 then v10.applyWith else nil,
		beginItem = if ItemRefresh then beginItem else nil,
		applyItem = if ItemRefresh then applyItem else nil,
		retry = ResolveResult,
		priority = GetSduiRetryPolicyFunction().getRequestPriority(),
		requestTimeoutSec = GetSduiRetryPolicyFunction().getFetchTimeoutSec(),
		onSettled = function(Tbl)
			-- upvalues: sendSettledEvents (copy), SduiRequestEndpointForCountersModule (copy), SduiLoadTimerModule (upval), GetSduiLoggerFunction (upval), SduiErrorsModule (upval), Replaced (copy), SurfaceKey (copy), HasDataRequest (copy), v9 (ref), v10 (copy), Timer (ref), SduiRequestStatus (copy), OnEntryFailed (copy), P2 (copy), reportHookError (copy), Flag (ref), Templates (copy), CommitPageSessionModule (upval), RequestOptions (copy), v2 (ref), GetResult (ref), v3 (ref), v4 (ref), OnResponse (copy), v8 (ref), CodecsModule (upval), GetSduiParseHelpersFunction (upval), SduiRequestEndpointForCountersModule1 (ref)
			if Tbl.item then
				sendSettledEvents(Tbl, SduiRequestEndpointForCountersModule, if Tbl.item.timer then SduiLoadTimerModule.wrap(Tbl.item.timer) else nil)
				
				if not Tbl.isOk and not Tbl.isDropped then
					GetSduiLoggerFunction().reportError(SduiErrorsModule.SduiErrorType.FailedToFetchPage, {
						message = `Item refresh failed for {Tbl.item.key}`,
						name = Replaced
					}, SurfaceKey)
				end
				return
			else
				local Tbl1 = Tbl
				
				if HasDataRequest and not Tbl.isOk then
					local Response = Tbl.response
					local IsStatusCodeBelow: boolean = Response ~= nil and (Response.statusCode >= 200 and Response.statusCode < 300)
					local V93 = v9 or (if v10 and (v10.hasFailed() or IsStatusCodeBelow and not v10.isReady()) then "data" else "templates")
					
					if V93 == "data" and IsStatusCodeBelow and v10 and v10.hasFailed() then
						Tbl1 = table.clone(Tbl)
						Tbl1.isOk = true
					end
					if V93 == "data" and Timer then
						Timer.updateRequestStatus(SduiRequestStatus.FailedToLoad)
					end
					if OnEntryFailed then
						local Success, Result = pcall(OnEntryFailed, V93, P2)
						
						if not Success then
							reportHookError("onEntryFailed", Result)
						end
					end
				end
				v9 = nil
				
				if Tbl.isOk and Tbl.page == nil and Flag then
					if not Templates then
						CommitPageSessionModule(RequestOptions.session, v2, GetResult, function(p14)
							-- upvalues: reportHookError (upval)
							reportHookError("session commit", p14)
						end)
					end
					local v11 = v3
					local v12 = v4
					
					if OnResponse ~= nil and v11 ~= nil and v12 ~= nil then
						local Success1, Result1 = pcall(OnResponse, v11, v12, P2)
						
						if not Success1 then
							reportHookError("onResponse", Result1)
						end
					end
				end
				if Tbl.page == nil then
					v3 = nil
				end
				local v13 = v8
				local Flag1 = false
				
				if v13 then
					v8 = nil
					local Response = Tbl.response
					
					if not Tbl.isOk and not Tbl.isDropped and Response and CodecsModule.isSuccess(Response.statusCode) and CodecsModule.isJsonResponse(Response) then
						Flag1 = true
						local FinalizeResult = v13.handler.finalize(Response.responseBody or "")
						
						if not FinalizeResult.isOk then
							if Timer then
								Timer.logUiResponseReceived()
								Timer.updateRequestStatus(SduiRequestStatus.LoadedFromNetwork)
								Timer.updateRequestStatus(SduiRequestStatus.FailedToLoad)
							end
							GetSduiLoggerFunction().reportError(SduiErrorsModule.SduiErrorType.FailedToFetchPage, {
								message = GetSduiParseHelpersFunction().stringifyValue(FinalizeResult.value),
								name = SurfaceKey
							}, SurfaceKey)
						end
					end
					v13.isDone = true
				end
				sendSettledEvents(Tbl1, SduiRequestEndpointForCountersModule1, Timer, Flag1)
			end
		end,
		onStale = function(p14)
			-- upvalues: SduiPageAnalytics (copy), SurfaceKey (copy), IsIsStreaming (copy)
			SduiPageAnalytics.sendStaleResponseDiscarded(SurfaceKey, if IsIsStreaming then "streaming" else "buffered", p14)
		end,
		analyticsKey = SurfaceKey,
		timing = table.freeze({
			mountedMilestone = "SduiComponentMounted",
			sink = SduiLoadTimerModule.sink(SduiDefinitionModule.configKey or (ResolveDataKeyModuleResult or SurfaceKey), Route),
			bodyReady = function(p14)
				-- upvalues: v5 (ref)
				v5 = p14
			end,
			servedFromCache = function(p14)
				-- upvalues: SduiLoadTimerModule (upval), SduiRequestStatus (copy)
				SduiLoadTimerModule.wrap(p14).updateRequestStatus(SduiRequestStatus.LoadedFromCache)
			end
		})
	})
end