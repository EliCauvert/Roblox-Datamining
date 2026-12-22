local SduiBuilder = script:FindFirstAncestor("SduiBuilder")
local Parent = SduiBuilder.Parent
local GetRuntimeHostFunction = require(Parent.Host.RuntimeHost).getRuntimeHost
local NextSduiDataVersionModule = require(script.Parent.nextSduiDataVersion)
local CryoModule = require(Parent.Cryo)
local SignalsModule = require(Parent.Signals)
local SduiClientBindingBuilderModule = require(SduiBuilder.SduiClientBindingBuilder)
local SduiDataBinderModule = require(SduiBuilder.SduiDataBinder)
local SduiErrorsModule = require(SduiBuilder.SduiErrors)
local SduiLoggerModule = require(SduiBuilder.SduiLogger)
local SduiUsageRecorderModule = require(SduiBuilder.Analytics.SduiUsageRecorder)
local AddSduiErrorContextFieldsModule = require(SduiBuilder.addSduiErrorContextFields)
local CreateBuilderConfigModule = require(SduiBuilder.createBuilderConfig)
local GetSduiTemplateStoreModule = require(SduiBuilder.getSduiTemplateStore)
local TemplateLocaleModule = require(SduiBuilder.templateLocale)
local RecordTemplateUsageModule = require(SduiBuilder.Analytics.recordTemplateUsage)
local SduiInputDataMergeModule = require(SduiBuilder.Response.SduiInputDataMerge)
local SduiProtobufResponseHelpersModule = require(SduiBuilder.Response.SduiProtobufResponseHelpers)

return function(p1, p2)
	-- upvalues: SduiDataBinderModule (copy), SduiLoggerModule (copy), SduiErrorsModule (copy), GetSduiTemplateStoreModule (copy), SduiProtobufResponseHelpersModule (copy), TemplateLocaleModule (copy), AddSduiErrorContextFieldsModule (copy), SduiUsageRecorderModule (copy), RecordTemplateUsageModule (copy), SduiInputDataMergeModule (copy), SignalsModule (copy), CreateBuilderConfigModule (copy), SduiClientBindingBuilderModule (copy), GetRuntimeHostFunction (copy), NextSduiDataVersionModule (copy), CryoModule (copy)
	local ParsePageEntriesFromResponseFunction = p2.parsePageEntriesFromResponse
	local ParseHydrationDataFromResponseFunction = p2.parseHydrationDataFromResponse
	local ParseTemplateEntriesFromResponseFunction = p2.parseTemplateEntriesFromResponse
	local ParseLocalizedLiteralsFromResponseFunction = p2.parseLocalizedLiteralsFromResponse
	local GetInputDataSignalsForRequestFunction = p2.getInputDataSignalsForRequest
	local SetInputDataSignalsForRequestFunction: (any, any, any) -> () = p2.setInputDataSignalsForRequest
	local SurfaceKey = p2.surfaceKey
	local ConfigCacheKey = p2.configCacheKey or p2.surfaceKey
	local EnableTemplateCache = p2.enableTemplateCache
	local IsIsTemplateApiResponse = p2.isTemplateApiResponse == true
	local IsIsRebuild = p2.isRebuild == true
	local RequestLocale = p2.requestLocale
	local PaginateResponse = p2.paginateResponse
	local BuildNextPageUrlFunction = p2.buildNextPageUrl
	local BuildNextPagePostBodyFunction = p2.buildNextPagePostBody
	local AllowNoConfigsBuilt = p2.allowNoConfigsBuilt
	local MergeStrategy = p2.mergeStrategy
	local EnableInputDataMerge = p2.enableInputDataMerge
	assert(ConfigCacheKey, "configCacheKey must exist")
	local LoadTimer = p2.loadTimer
	local CreateSduiRouteInfoFunction = p2.createSduiRouteInfo
	
	local function _(p3)
		-- upvalues: LoadTimer (copy)
		if LoadTimer then
			LoadTimer[p3]()
		end
	end
	
	if LoadTimer then
		LoadTimer.logResponseDataUpdateBegin()
	end
	if ParseHydrationDataFromResponseFunction and not IsIsRebuild then
		local Success, Result = pcall(function()
			-- upvalues: ParseHydrationDataFromResponseFunction (copy), p1 (copy), SduiDataBinderModule (upval), p2 (copy)
			local ParseHydrationDataFromResponseResult = ParseHydrationDataFromResponseFunction(p1)
			
			if ParseHydrationDataFromResponseResult ~= nil then
				SduiDataBinderModule.updateDataStores(ParseHydrationDataFromResponseResult, p2.isStoredCopy == true)
			end
		end)
		
		if not Success then
			SduiLoggerModule.reportError(SduiErrorsModule.SduiErrorType.FailedToUpdateDataStores, { name = ConfigCacheKey, message = Result }, SurfaceKey)
		end
	end
	local t = {}
	local v1 = nil
	local Templates = nil
	local Mapping = nil
	
	if ParseTemplateEntriesFromResponseFunction then
		local Success1, Result1 = pcall(function()
			-- upvalues: t (ref), ParseTemplateEntriesFromResponseFunction (copy), p1 (copy), IsIsRebuild (copy), EnableTemplateCache (copy), v1 (ref), Templates (ref), IsIsTemplateApiResponse (copy), Mapping (ref)
			local ParseTemplateEntriesFromResponseResult, ParseTemplateEntriesFromResponseResult2, ParseTemplateEntriesFromResponseResult3 = ParseTemplateEntriesFromResponseFunction(p1, true)
			t = ParseTemplateEntriesFromResponseResult2
			
			if not IsIsRebuild then
				if not EnableTemplateCache then
					v1 = ParseTemplateEntriesFromResponseResult3
				end
				Templates = ParseTemplateEntriesFromResponseResult
				
				if EnableTemplateCache and ParseTemplateEntriesFromResponseResult3 ~= nil and (IsIsTemplateApiResponse or next(ParseTemplateEntriesFromResponseResult3) ~= nil) then
					Mapping = ParseTemplateEntriesFromResponseResult3
				end
				return
			elseif EnableTemplateCache then
				t = {}
				
				return
			else
				v1 = ParseTemplateEntriesFromResponseResult3
			end
		end)
		
		if not Success1 then
			SduiLoggerModule.reportError(SduiErrorsModule.SduiErrorType.FailedToAddTemplates, { name = ConfigCacheKey, message = Result1 }, SurfaceKey)
		end
	end
	local function getTemplateIdForRCT(p3)
		-- upvalues: EnableTemplateCache (copy), GetSduiTemplateStoreModule (upval), SurfaceKey (copy), v1 (ref)
		return if EnableTemplateCache then GetSduiTemplateStoreModule().getCachedRobloxComponentToTemplateId(SurfaceKey)[p3] else v1 and v1[p3]
	end
	
	local function createErrorContextForRCT(RobloxComponentType, p3)
		-- upvalues: SurfaceKey (copy), EnableTemplateCache (copy), GetSduiTemplateStoreModule (upval), v1 (ref)
		local FullName = nil
		
		if p3 then
			FullName = if RobloxComponentType then `{SurfaceKey}.{RobloxComponentType}` else SurfaceKey
			local Identifier = p3.identifier
			
			if Identifier and Identifier ~= "" then
				FullName = `{FullName}[{Identifier}]`
			end
		end
		return {
			fullName = FullName,
			rctPath = RobloxComponentType,
			templateId = if RobloxComponentType then if EnableTemplateCache then GetSduiTemplateStoreModule().getCachedRobloxComponentToTemplateId(SurfaceKey)[RobloxComponentType] else v1 and v1[RobloxComponentType] else nil
		}
	end
	
	local ParseLocalizedLiteralsFromResponseResult = if ParseLocalizedLiteralsFromResponseFunction then ParseLocalizedLiteralsFromResponseFunction(p1) else SduiProtobufResponseHelpersModule.parseLocalizedLiteralsFromResponse(p1)
	
	if not IsIsRebuild and (Templates ~= nil or Mapping ~= nil or ParseLocalizedLiteralsFromResponseResult ~= nil) then
		GetSduiTemplateStoreModule().applyLive({
			surfaceKey = SurfaceKey,
			locale = RequestLocale or TemplateLocaleModule.current(),
			templates = Templates,
			mapping = Mapping,
			isCompleteMapping = IsIsTemplateApiResponse,
			literals = ParseLocalizedLiteralsFromResponseResult
		})
	end
	if LoadTimer then
		LoadTimer.logResponseDataUpdateEnd()
	end
	if LoadTimer then
		LoadTimer.logSduiTreeBuildBegin()
	end
	local ParsePageEntriesFromResponseResult = if ParsePageEntriesFromResponseFunction then ParsePageEntriesFromResponseFunction(p1) else {}
	
	local function resolveTemplateForRobloxComponent(Name, p3)
		-- upvalues: t (ref), GetSduiTemplateStoreModule (upval), SurfaceKey (copy), AddSduiErrorContextFieldsModule (upval), createErrorContextForRCT (copy), SduiLoggerModule (upval), SduiErrorsModule (upval)
		local Entry = t[Name]
		
		if Entry == nil then
			Entry = GetSduiTemplateStoreModule().getTemplateForRobloxComponent(SurfaceKey, Name)
		end
		if Entry == nil then
			local config = {
				name = Name,
				message = `Backend omitted template for {Name} but it could not be resolved from the surface cache + template store`
			}
			AddSduiErrorContextFieldsModule(config, (createErrorContextForRCT(Name, p3)))
			SduiLoggerModule.reportError(SduiErrorsModule.SduiErrorType.MissingCachedTemplate, config, SurfaceKey)
		end
		return Entry
	end
	
	local TemplatesSeenForResult = SduiUsageRecorderModule.templatesSeenFor(SurfaceKey)
	
	local _ = function(Key)
		-- upvalues: TemplatesSeenForResult (copy), RecordTemplateUsageModule (upval), SurfaceKey (copy), SduiUsageRecorderModule (upval)
		if TemplatesSeenForResult and Key and not TemplatesSeenForResult[Key] then
			TemplatesSeenForResult[Key] = true
			pcall(RecordTemplateUsageModule, SurfaceKey, Key)
			SduiUsageRecorderModule.scheduleFlush()
		end
	end
	
	local t1 = {}
	local v2 = nil
	
	for _, value in ParsePageEntriesFromResponseResult do
		local Identifier = value.identifier
		local Text = if Identifier and Identifier ~= "" then `{ConfigCacheKey}_{Identifier}` else ConfigCacheKey
		local ComponentInputData = value.componentInputData
		local InputDataSignalsForRequest = GetInputDataSignalsForRequestFunction(Text)
		local GetResult = InputDataSignalsForRequest.get(false)
		local HasGetResult: boolean = IsIsRebuild and GetResult ~= nil
		
		if HasGetResult or not PaginateResponse and not EnableInputDataMerge or not GetResult then
			if not HasGetResult then
				if SetInputDataSignalsForRequestFunction then
					local Signal, Signal2 = SignalsModule.createSignal(nil)
					InputDataSignalsForRequest = { get = Signal, set = Signal2 }
				end
				InputDataSignalsForRequest.set(ComponentInputData)
			end
		elseif ComponentInputData then
			InputDataSignalsForRequest.set((SduiInputDataMergeModule.merge(InputDataSignalsForRequest.get(false), ComponentInputData, MergeStrategy)))
		end
		if IsIsRebuild or not (if PaginateResponse then GetResult else EnableInputDataMerge and GetResult) then
			local RobloxComponentType = value.robloxComponentType
			
			if RobloxComponentType then
				local ResolveTemplateForRobloxComponentResult = if EnableTemplateCache then resolveTemplateForRobloxComponent(RobloxComponentType, value) else t[RobloxComponentType]
				
				if not ResolveTemplateForRobloxComponentResult then
					if not EnableTemplateCache then
						local config = {
							name = RobloxComponentType,
							message = `Missing template for robloxComponentType {RobloxComponentType}`
						}
						AddSduiErrorContextFieldsModule(config, (createErrorContextForRCT(RobloxComponentType, value)))
						SduiLoggerModule.reportError(SduiErrorsModule.SduiErrorType.FailedToMapRobloxComponentToTemplate, config, SurfaceKey)
						continue
					end
					continue
				end
				if TemplatesSeenForResult and ResolveTemplateForRobloxComponentResult and not TemplatesSeenForResult[ResolveTemplateForRobloxComponentResult] then
					TemplatesSeenForResult[ResolveTemplateForRobloxComponentResult] = true
					pcall(RecordTemplateUsageModule, SurfaceKey, ResolveTemplateForRobloxComponentResult)
					SduiUsageRecorderModule.scheduleFlush()
				end
				local v3 = nil
				local Success2, Result2 = pcall(function()
					-- upvalues: CreateBuilderConfigModule (upval), SurfaceKey (copy), ConfigCacheKey (copy), EnableTemplateCache (copy), resolveTemplateForRobloxComponent (copy), t (ref), TemplatesSeenForResult (copy), RecordTemplateUsageModule (upval), SduiUsageRecorderModule (upval), getTemplateIdForRCT (copy), GetSduiTemplateStoreModule (upval), CreateSduiRouteInfoFunction (copy), v3 (ref), SduiClientBindingBuilderModule (upval), ResolveTemplateForRobloxComponentResult (copy), value (copy), InputDataSignalsForRequest (ref), RobloxComponentType (copy), Identifier (copy)
					return (SduiClientBindingBuilderModule.buildConfigForComponent(ResolveTemplateForRobloxComponentResult, if value.componentInputDataGetter then value.componentInputDataGetter else InputDataSignalsForRequest.get, CreateBuilderConfigModule({
						appPage = SurfaceKey,
						debugName = ConfigCacheKey,
						getTemplateForRobloxComponent = function(Name)
							-- upvalues: EnableTemplateCache (upval), resolveTemplateForRobloxComponent (upval), t (upval), TemplatesSeenForResult (upval), RecordTemplateUsageModule (upval), SurfaceKey (upval), SduiUsageRecorderModule (upval)
							local ResolveTemplateForRobloxComponentResult = if EnableTemplateCache then resolveTemplateForRobloxComponent(Name) else t[Name]
							
							if TemplatesSeenForResult and ResolveTemplateForRobloxComponentResult and not TemplatesSeenForResult[ResolveTemplateForRobloxComponentResult] then
								TemplatesSeenForResult[ResolveTemplateForRobloxComponentResult] = true
								pcall(RecordTemplateUsageModule, SurfaceKey, ResolveTemplateForRobloxComponentResult)
								SduiUsageRecorderModule.scheduleFlush()
							end
							return ResolveTemplateForRobloxComponentResult
						end,
						getTemplateIdForRCT = getTemplateIdForRCT,
						resolveTranslation = function(p4)
							-- upvalues: GetSduiTemplateStoreModule (upval), SurfaceKey (upval)
							return GetSduiTemplateStoreModule().resolveTranslation(p4, SurfaceKey)
						end,
						configKey = ConfigCacheKey,
						getSduiRouteInfo = if CreateSduiRouteInfoFunction then function()
							-- upvalues: v3 (upval)
							return v3
						end else nil
					}), nil, nil, nil, nil, RobloxComponentType, Identifier))
				end)
				
				if Success2 then
					if SetInputDataSignalsForRequestFunction then
						if v2 == nil then
							v2 = {}
						end
						assert(v2, "rebuiltInputDataSignals is nil")
						v2[Text] = InputDataSignalsForRequest
					end
					if t1[Text] then
						local config = {
							name = RobloxComponentType,
							message = `Existing config found for cacheKey {Text}. Need to specify identifer in page entry for multiple configs`
						}
						AddSduiErrorContextFieldsModule(config, Result2 and Result2.errorContext)
						SduiLoggerModule.reportError(SduiErrorsModule.SduiErrorType.DuplicateOrMissingIdentifier, config, SurfaceKey)
					end
					local NowResult = GetRuntimeHostFunction().clock.now()
					local NextSduiDataVersionModuleResult = NextSduiDataVersionModule()
					
					if CreateSduiRouteInfoFunction then
						v3 = CreateSduiRouteInfoFunction(NowResult, NextSduiDataVersionModuleResult)
					end
					t1[Text] = {
						config = Result2,
						dataUpdatedTimestamp = NowResult,
						dataVersion = NextSduiDataVersionModuleResult,
						identifier = Identifier,
						robloxComponentType = RobloxComponentType,
						category = value.category,
						surfacing = value.surfacing
					}
				else
					local config = { name = RobloxComponentType, message = `{Result2}` }
					AddSduiErrorContextFieldsModule(config, (createErrorContextForRCT(RobloxComponentType, value)))
					SduiLoggerModule.reportError(SduiErrorsModule.SduiErrorType.FailedToBuildClientBindingConfig, config, SurfaceKey)
				end
				if value.title and t1[Text] then
					t1[Text].title = value.title
				end
			else
				local config = {
					message = "Page entry missing robloxComponentType",
					name = ConfigCacheKey
				}
				local config1 = config
				local FullName: string? = nil
				
				if value then
					FullName = SurfaceKey
					local Identifier1 = value.identifier
					
					if Identifier1 and Identifier1 ~= "" then
						FullName = `{FullName}[{Identifier1}]`
					end
				end
				AddSduiErrorContextFieldsModule(config1, { rctPath = nil, templateId = nil, fullName = FullName })
				SduiLoggerModule.reportError(SduiErrorsModule.SduiErrorType.FailedToAddTemplates, config, SurfaceKey)
				continue
			end
		end
		t1[Text] = t1[Text] or {}
		
		if BuildNextPageUrlFunction then
			t1[Text].nextPageUrl = BuildNextPageUrlFunction(p1) or ""
		else
			t1[Text].nextPageUrl = ""
		end
		if BuildNextPagePostBodyFunction then
			local NextPagePostBody = BuildNextPagePostBodyFunction(p1)
			t1[Text].nextPagePostBody = if NextPagePostBody then NextPagePostBody else CryoModule.None
		end
	end
	if SetInputDataSignalsForRequestFunction and v2 then
		for i, value1 in v2 do
			SetInputDataSignalsForRequestFunction(ConfigCacheKey, i, value1)
		end
	end
	local Flag = false
	
	for _ in t1 do
		Flag = true
		break
	end
	if not Flag and not PaginateResponse and not AllowNoConfigsBuilt then
		SduiLoggerModule.reportError(SduiErrorsModule.SduiErrorType.NoComponentConfigsBuilt, {
			name = ConfigCacheKey,
			message = `No configs built when handling proto response for {ConfigCacheKey}`
		}, SurfaceKey)
	end
	if LoadTimer then
		LoadTimer.logSduiTreeBuildEnd()
	end
	local function getTemplateForRobloxComponent(Name)
		-- upvalues: EnableTemplateCache (copy), resolveTemplateForRobloxComponent (copy), t (ref)
		return if EnableTemplateCache then resolveTemplateForRobloxComponent(Name) else t[Name]
	end
	
	local function getKnownTemplates()
		-- upvalues: t (ref), EnableTemplateCache (copy), GetSduiTemplateStoreModule (upval), SurfaceKey (copy)
		local List = {}
		
		for _, value in t do
			table.insert(List, value)
		end
		if EnableTemplateCache then
			local SduiTemplateStoreModule = GetSduiTemplateStoreModule()
			
			for _, value1 in SduiTemplateStoreModule.getCachedRobloxComponentToTemplateId(SurfaceKey) do
				local Template = SduiTemplateStoreModule.getTemplate(value1)
				
				if Template ~= nil then
					table.insert(List, Template)
				end
			end
		end
		return List
	end
	
	local ProcessClientHints = if IsIsRebuild then nil else p2.processClientHints
	
	if LoadTimer then
		LoadTimer.logSduiClientHintsBegin()
	end
	local Success3, Result3 = pcall(function()
		-- upvalues: ProcessClientHints (copy), ParsePageEntriesFromResponseResult (copy), getTemplateForRobloxComponent (copy), getKnownTemplates (copy)
		if ProcessClientHints then
			ProcessClientHints({
				pageEntries = ParsePageEntriesFromResponseResult,
				getTemplateForRobloxComponent = getTemplateForRobloxComponent,
				getKnownTemplates = getKnownTemplates
			})
		end
	end)
	
	if LoadTimer then
		LoadTimer.logSduiClientHintsEnd()
	end
	if not Success3 then
		SduiLoggerModule.reportError(SduiErrorsModule.SduiErrorType.FailedToProcessClientHints, { name = ConfigCacheKey, message = Result3 }, SurfaceKey)
	end
	return t1, p1
end