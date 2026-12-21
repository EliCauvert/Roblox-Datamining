local Parent = script:FindFirstAncestor("SduiPage").Parent
local DataStatus = require(Parent.Data.DataStatus).DataStatus
local PromiseModule = require(Parent.Promise)
local GetRuntimeHostFunction = require(Parent.Host.RuntimeHost).getRuntimeHost
local BuildRequestModule = require(Parent.HttpClient.buildRequest)
local DecodeSduiResponseModule = require(Parent.SduiBuilder.Response.decodeSduiResponse)
local HandleSduiApiResponseModule = require(Parent.SduiBuilder.Response.handleSduiApiResponse)
local GetSduiPageAnalyticsFunction = require(Parent.SduiBuilder.lazySduiModules).getSduiPageAnalytics
local GetSduiProtobufResponseHelpersFunction = require(Parent.SduiBuilder.lazySduiModules).getSduiProtobufResponseHelpers
local GetSduiRetryPolicyFunction = require(Parent.SduiBuilder.lazySduiModules).getSduiRetryPolicy
local TemplateLocaleModule = require(Parent.SduiBuilder.templateLocale)
local GetSduiRequestEndpointForCountersModule = require(script.Parent.getSduiRequestEndpointForCounters)
local GetSduiTemplateFetchStoreModule = require(script.Parent.getSduiTemplateFetchStore)
local InputDataHooksModule = require(script.Parent.inputDataHooks)
local SduiProtoModule = require(script.Parent.sduiProto)
local SduiTemplateRequestModule = require(script.Parent.sduiTemplateRequest)
local SendSduiSettledTelemetryModule = require(script.Parent.sendSduiSettledTelemetry)

local function _()
	-- upvalues: GetRuntimeHostFunction (copy)
	return GetRuntimeHostFunction().navigation.currentRoute(false) or ""
end

local function sendOptions(Request, LoadTimer, Callback)
	-- upvalues: GetSduiRequestEndpointForCountersModule (copy), BuildRequestModule (copy), GetSduiRetryPolicyFunction (copy), GetSduiPageAnalyticsFunction (copy), GetRuntimeHostFunction (copy), SduiProtoModule (copy), DecodeSduiResponseModule (copy)
	local SduiRequestEndpointForCountersModule = GetSduiRequestEndpointForCountersModule(BuildRequestModule.sduiRequestUrl(Request))
	local ResolveResult = GetSduiRetryPolicyFunction().resolve(nil)
	
	if ResolveResult then
		function ResolveResult.onRetry(p1)
			-- upvalues: Callback (copy), GetSduiPageAnalyticsFunction (upval), GetRuntimeHostFunction (upval), SduiRequestEndpointForCountersModule (copy)
			if Callback == nil or Callback() then
				GetSduiPageAnalyticsFunction().sendRequestRetryCounter("TemplatePrewarm", GetRuntimeHostFunction().navigation.currentRoute(false) or "", SduiRequestEndpointForCountersModule, p1)
				
				return
			end
		end
	end
	local BodyDecoderResult = SduiProtoModule.bodyDecoder(SduiProtoModule.resolveMessage("apppageplatform.templates.template_api_messages", "GetTemplatesResponse"))
	
	return {
		analyticsKey = "TemplatePrewarm",
		decode = function(Body)
			-- upvalues: DecodeSduiResponseModule (upval), BodyDecoderResult (copy), LoadTimer (copy)
			return DecodeSduiResponseModule({
				surfaceKey = "TemplatePrewarm",
				configCacheKey = "TemplatePrewarm",
				body = Body,
				decodeResponse = BodyDecoderResult,
				loadTimer = LoadTimer
			})
		end,
		retry = ResolveResult,
		priority = GetSduiRetryPolicyFunction().getRequestPriority()
	}
end

return table.freeze({
	forSurfaces = function(p1)
		-- upvalues: GetSduiTemplateFetchStoreModule (copy), TemplateLocaleModule (copy), DataStatus (copy), PromiseModule (copy), SduiProtoModule (copy), SduiTemplateRequestModule (copy), BuildRequestModule (copy), sendOptions (copy), GetSduiProtobufResponseHelpersFunction (copy), InputDataHooksModule (copy), HandleSduiApiResponseModule (copy), GetSduiRetryPolicyFunction (copy), SendSduiSettledTelemetryModule (copy), GetRuntimeHostFunction (copy), GetSduiRequestEndpointForCountersModule (copy), GetSduiPageAnalyticsFunction (copy)
		local SduiTemplateFetchStoreModule = GetSduiTemplateFetchStoreModule()
		local Surfaces = p1.surfaces
		
		if p1.isBackground == true then
			local TemplatePrewarmName: string = `TemplatePrewarm-{Surfaces[1].surfaceKey}-{TemplateLocaleModule.current()}`
			
			if SduiTemplateFetchStoreModule.status(TemplatePrewarmName)(false) == DataStatus.Failed and not SduiTemplateFetchStoreModule.peek(TemplatePrewarmName) then
				return PromiseModule.resolve(false)
			end
		end
		local Request = p1.request
		local LoadTimer = p1.loadTimer
		local IsApplicableFunction = p1.isApplicable
		local v1 = nil
		local v2 = nil
		local CurrentResult = nil
		local Flag = false
		
		local function sendOnce()
			-- upvalues: v1 (ref), CurrentResult (ref), TemplateLocaleModule (upval), SduiProtoModule (upval), SduiTemplateRequestModule (upval), Surfaces (copy), BuildRequestModule (upval), Request (copy), sendOptions (upval), LoadTimer (copy), IsApplicableFunction (copy), v2 (ref)
			local v3 = v1
			
			if v3 == nil then
				CurrentResult = TemplateLocaleModule.current()
				local SendRequestResult, SendRequestResult2 = BuildRequestModule.sendRequest(Request, {
					message = SduiProtoModule.resolveRequest("apppageplatform.templates.template_api_messages", "GetTemplatesRequest").new(SduiTemplateRequestModule.buildGroupFields(Surfaces))
				}, (sendOptions(Request, LoadTimer, IsApplicableFunction)))
				v3 = SendRequestResult
				v1 = SendRequestResult
				v2 = SendRequestResult2
			end
			return v3
		end
		
		local List = {}
		
		for _, surface in Surfaces do
			local SurfaceKey = surface.surfaceKey
			local DisplayLocation = surface.displayLocation
			local TemplatePrewarmName: string = `TemplatePrewarm-{SurfaceKey}-{TemplateLocaleModule.current()}`
			table.insert(List, SduiTemplateFetchStoreModule.fetchIfNeeded(TemplatePrewarmName, {
				send = sendOnce,
				apply = function(p2, _): boolean
					-- upvalues: GetSduiProtobufResponseHelpersFunction (upval), InputDataHooksModule (upval), HandleSduiApiResponseModule (upval), SurfaceKey (copy), TemplatePrewarmName (copy), SduiTemplateRequestModule (upval), DisplayLocation (copy), CurrentResult (ref), LoadTimer (copy)
					local SduiProtobufResponseHelpers = GetSduiProtobufResponseHelpersFunction()
					local InputDataHooksModuleResult, InputDataHooksModuleResult2 = InputDataHooksModule({})
					HandleSduiApiResponseModule(p2, {
						allowNoConfigsBuilt = true,
						enableTemplateCache = true,
						isTemplateApiResponse = true,
						surfaceKey = SurfaceKey,
						configCacheKey = TemplatePrewarmName,
						parseHydrationDataFromResponse = SduiProtobufResponseHelpers.parseHydrationDataFromResponse,
						parseTemplateEntriesFromResponse = function(p3)
							-- upvalues: SduiTemplateRequestModule (upval), DisplayLocation (upval)
							return SduiTemplateRequestModule.parseForDisplayLocation(p3, DisplayLocation)
						end,
						parsePageEntriesFromResponse = SduiProtobufResponseHelpers.parsePageEntriesFromResponse,
						parseLocalizedLiteralsFromResponse = SduiProtobufResponseHelpers.parseLocalizedLiteralsFromResponse,
						getInputDataSignalsForRequest = InputDataHooksModuleResult,
						setInputDataSignalsForRequest = InputDataHooksModuleResult2,
						requestLocale = CurrentResult,
						loadTimer = LoadTimer
					})
					
					return true
				end,
				requestTimeoutSec = GetSduiRetryPolicyFunction().getFetchTimeoutSec(),
				onSettled = function(p2)
					-- upvalues: Flag (ref), IsApplicableFunction (copy), v2 (ref), SendSduiSettledTelemetryModule (upval), GetRuntimeHostFunction (upval), GetSduiRequestEndpointForCountersModule (upval), BuildRequestModule (upval), Request (copy), LoadTimer (copy)
					if not Flag and (IsApplicableFunction == nil or IsApplicableFunction()) then
						Flag = true
						local v3 = v2
						SendSduiSettledTelemetryModule("TemplatePrewarm", GetRuntimeHostFunction().navigation.currentRoute(false) or "", GetSduiRequestEndpointForCountersModule(BuildRequestModule.sduiRequestUrl(Request)), {
							isOk = p2.isOk,
							response = if v3 then v3.state(false).response else nil,
							isDropped = p2.isDropped,
							undecodedBody = { name = "TemplatePrewarm", timer = LoadTimer }
						})
						
						return
					end
				end,
				onStale = function(p2)
					-- upvalues: GetSduiPageAnalyticsFunction (upval), SurfaceKey (copy)
					GetSduiPageAnalyticsFunction().sendStaleResponseDiscarded(SurfaceKey, "buffered", p2)
				end
			}, {
				shouldForce = p1.isForced == true or SduiTemplateFetchStoreModule.status(TemplatePrewarmName)(false) == DataStatus.Failed,
				isApplicable = IsApplicableFunction
			}))
		end
		return PromiseModule.all(List):andThen(function(Result): boolean
			-- upvalues: List (copy)
			for i = 1, #List do
				if Result[i] ~= true then
					return false
				end
			end
			return true
		end)
	end,
	keyOf = function(p2): string
		-- upvalues: TemplateLocaleModule (copy)
		return `TemplatePrewarm-{p2}-{TemplateLocaleModule.current()}`
	end
})