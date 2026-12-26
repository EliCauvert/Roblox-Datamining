-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 18.1ms ]]

local SduiSharedUtilities = script:FindFirstAncestor("SduiSharedUtilities")
local Parent = SduiSharedUtilities.Parent
local SignalsModule = require(Parent.Signals)
local SduiCoreSystemModule = require(Parent.SduiCoreSystem)
local SduiErrors = SduiCoreSystemModule.SduiErrors
local AddSduiErrorContextFieldsFunction = SduiCoreSystemModule.addSduiErrorContextFields
local SduiLogger = SduiCoreSystemModule.SduiLogger
local SduiUsageRecorder = SduiCoreSystemModule.SduiUsageRecorder
local RecordTemplateUsage = SduiCoreSystemModule.recordTemplateUsage
local GetSduiTemplateStoreModule = require(SduiSharedUtilities.getSduiTemplateStore)
local SduiProtobufResponseHelpersModule = require(SduiSharedUtilities.SduiProtobufResponseHelpers)
local _ = require(SduiSharedUtilities.SduiLoadTimer)
local SduiRequestStatus = require(SduiSharedUtilities.SduiIntegrationTypes).SduiRequestStatus
local SduiInputDataMergeModule = require(SduiSharedUtilities.SduiInputDataMerge)
local ProcessClientHintsModule = require(SduiSharedUtilities.processClientHints)
local GetSduiClientBindingBuilderFunction = SduiCoreSystemModule.getSduiClientBindingBuilder
local CreateBuilderConfigFunction = SduiCoreSystemModule.createBuilderConfig
local GetSduiDataBinderFunction = SduiCoreSystemModule.getSduiDataBinder
local FFlagSduiErrorPaths = require(Parent.SharedFlags).FFlagSduiErrorPaths
local FFlagSduiAllowNoConfigsBuilt = require(Parent.SharedFlags).FFlagSduiAllowNoConfigsBuilt
local FFlagSduiAlwaysCacheWithIdentifier = require(Parent.SharedFlags).FFlagSduiAlwaysCacheWithIdentifier
local FFlagLuaAppEnableSduiHomePage = require(Parent.SharedFlags).FFlagLuaAppEnableSduiHomePage
local FFlagSduiStreamingRefreshReplacesInputData = require(Parent.SharedFlags).FFlagSduiStreamingRefreshReplacesInputData
local FFlagSduiPreloadImageClientHint = require(Parent.SharedFlags).FFlagSduiPreloadImageClientHint
local FFlagSduiFreshInputDataSignalOnRebuild = require(Parent.SharedFlags).FFlagSduiFreshInputDataSignalOnRebuild
local FFlagSduiSharedLocalizedLiterals = require(Parent.SharedFlags).FFlagSduiSharedLocalizedLiterals
local FFlagLuaAppSduiHomePageSupport = require(Parent.SharedFlags).FFlagLuaAppSduiHomePageSupport
local CryoModule = require(Parent.Cryo)

local function mergeTables(p1, List)
	-- upvalues: mergeTables (copy)
	for i, Value in List do
		if typeof(Value) ~= "table" then
			p1[i] = Value
			continue
		end
		if p1[i] == nil then
			p1[i] = {}
		end
		if #Value > 0 then
			for _, Value1 in Value do
				table.insert(p1[i], Value1)
			end
		else
			mergeTables(p1[i], Value)
		end
	end
end

local function getLocalizedLiteral(p2)
	-- upvalues: GetSduiTemplateStoreModule (copy)
	return GetSduiTemplateStoreModule().getLocalizedLiterals()[p2]
end

return function(p2)
	-- upvalues: FFlagSduiAllowNoConfigsBuilt (copy), FFlagLuaAppEnableSduiHomePage (copy), FFlagSduiStreamingRefreshReplacesInputData (copy), SduiRequestStatus (copy), SduiLogger (copy), SduiErrors (copy), GetSduiDataBinderFunction (copy), FFlagSduiErrorPaths (copy), GetSduiTemplateStoreModule (copy), RecordTemplateUsage (copy), SduiUsageRecorder (copy), SduiProtobufResponseHelpersModule (copy), FFlagSduiSharedLocalizedLiterals (copy), AddSduiErrorContextFieldsFunction (copy), FFlagSduiPreloadImageClientHint (copy), FFlagSduiAlwaysCacheWithIdentifier (copy), SduiInputDataMergeModule (copy), FFlagSduiFreshInputDataSignalOnRebuild (copy), SignalsModule (copy), CreateBuilderConfigFunction (copy), getLocalizedLiteral (copy), GetSduiClientBindingBuilderFunction (copy), FFlagLuaAppSduiHomePageSupport (copy), CryoModule (copy), ProcessClientHintsModule (copy)
	local Response = p2.response
	local DecodeResponseFunction = p2.decodeResponse
	local ParsePageEntriesFromResponseFunction = p2.parsePageEntriesFromResponse
	local ParseHydrationDataFromResponseFunction = p2.parseHydrationDataFromResponse
	local ParseTemplateEntriesFromResponseFunction = p2.parseTemplateEntriesFromResponse
	local ParseLocalizedLiteralsFromResponseFunction = p2.parseLocalizedLiteralsFromResponse
	local GetInputDataSignalsForRequestFunction = p2.getInputDataSignalsForRequest
	local SetInputDataSignalsForRequestFunction: (any, any, any) -> () = p2.setInputDataSignalsForRequest
	local LoadTimer = p2.loadTimer
	local SurfaceKey = p2.surfaceKey
	local ConfigCacheKey = p2.configCacheKey or p2.surfaceKey
	local EnableTemplateCache = p2.enableTemplateCache
	local PaginateResponse = p2.paginateResponse
	local BuildNextPageUrlFunction = p2.buildNextPageUrl
	local BuildNextPagePostBodyFunction = p2.buildNextPagePostBody
	local AllowNoConfigsBuilt = if FFlagSduiAllowNoConfigsBuilt then p2.allowNoConfigsBuilt else nil
	local MergeStrategy = p2.mergeStrategy
	local EnableInputDataMerge = if FFlagLuaAppEnableSduiHomePage then p2.enableInputDataMerge else FFlagSduiStreamingRefreshReplacesInputData and p2.enableInputDataMerge
	assert(ConfigCacheKey, "configCacheKey must exist")
	LoadTimer.logNetRequestStats(Response.stats or {})
	LoadTimer.logResponseDecodeBegin()
	local Success, Result = pcall(function()
		-- upvalues: DecodeResponseFunction (copy), Response (copy)
		return (DecodeResponseFunction(Response.responseBody))
	end)
	LoadTimer.logResponseDecodeEnd()
	
	if not Success then
		LoadTimer.updateRequestStatus(SduiRequestStatus.FailedToLoad)
		SduiLogger.reportError(SduiErrors.SduiErrorType.FailedToDecodeResponse, { name = ConfigCacheKey, message = Result }, SurfaceKey)
		error("Failed to decode")
	end
	LoadTimer.logResponseDataUpdateBegin()
	
	if ParseHydrationDataFromResponseFunction then
		local Success1, Result1 = pcall(function()
			-- upvalues: ParseHydrationDataFromResponseFunction (copy), Result (copy), GetSduiDataBinderFunction (upval)
			local ParseHydrationDataFromResponseResult = ParseHydrationDataFromResponseFunction(Result)
			
			if ParseHydrationDataFromResponseResult ~= nil then
				GetSduiDataBinderFunction().updateDataStores(ParseHydrationDataFromResponseResult)
			end
		end)
		
		if not Success1 then
			SduiLogger.reportError(SduiErrors.SduiErrorType.FailedToUpdateDataStores, { name = ConfigCacheKey, message = Result1 }, SurfaceKey)
		end
	end
	local T = {}
	local v1 = nil
	
	if ParseTemplateEntriesFromResponseFunction then
		local Success2, Result2 = pcall(function()
			-- upvalues: T (ref), ParseTemplateEntriesFromResponseFunction (copy), Result (copy), FFlagSduiErrorPaths (upval), EnableTemplateCache (copy), v1 (ref), GetSduiTemplateStoreModule (upval), SurfaceKey (copy), RecordTemplateUsage (upval), SduiUsageRecorder (upval)
			local ParseTemplateEntriesFromResponseResult, ParseTemplateEntriesFromResponseResult2, ParseTemplateEntriesFromResponseResult3 = ParseTemplateEntriesFromResponseFunction(Result, if FFlagSduiErrorPaths then true else EnableTemplateCache)
			T = ParseTemplateEntriesFromResponseResult2
			
			if FFlagSduiErrorPaths and not EnableTemplateCache then
				v1 = ParseTemplateEntriesFromResponseResult3
			end
			GetSduiTemplateStoreModule().addTemplates(ParseTemplateEntriesFromResponseResult)
			
			if EnableTemplateCache then
				GetSduiTemplateStoreModule().recordSurfaceTemplates(SurfaceKey, ParseTemplateEntriesFromResponseResult3)
			end
			if ParseTemplateEntriesFromResponseResult then
				for _, Value in ParseTemplateEntriesFromResponseResult do
					pcall(RecordTemplateUsage, SurfaceKey, Value)
				end
				SduiUsageRecorder.scheduleFlush()
			end
		end)
		
		if not Success2 then
			SduiLogger.reportError(SduiErrors.SduiErrorType.FailedToAddTemplates, { name = ConfigCacheKey, message = Result2 }, SurfaceKey)
		end
	end
	local function getTemplateIdForRCT(RctPath) --[[ Line: 244 | Recovered 1 call inlined by the compiler ]]
		-- upvalues: EnableTemplateCache (copy), GetSduiTemplateStoreModule (upval), SurfaceKey (copy), v1 (ref)
		return if EnableTemplateCache then GetSduiTemplateStoreModule().getCachedRobloxComponentToTemplateId(SurfaceKey)[RctPath] else v1 and v1[RctPath]
	end
	
	local function createErrorContextForRCT(RobloxComponentType, p3)
		-- upvalues: SurfaceKey (copy), EnableTemplateCache (copy), GetSduiTemplateStoreModule (upval), v1 (ref), getTemplateIdForRCT (copy)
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
			templateId = if RobloxComponentType then getTemplateIdForRCT(RobloxComponentType) else nil
		}
	end
	
	LoadTimer.logResponseDataUpdateEnd()
	LoadTimer.logSduiTreeBuildBegin()
	local ParsePageEntriesFromResponseResult = if ParsePageEntriesFromResponseFunction then ParsePageEntriesFromResponseFunction(Result) else {}
	local ParseLocalizedLiteralsFromResponseResult = if ParseLocalizedLiteralsFromResponseFunction then ParseLocalizedLiteralsFromResponseFunction(Result) else SduiProtobufResponseHelpersModule.parseLocalizedLiteralsFromResponse(Result)
	
	if FFlagSduiSharedLocalizedLiterals and ParseLocalizedLiteralsFromResponseResult then
		GetSduiTemplateStoreModule().addLocalizedLiterals(ParseLocalizedLiteralsFromResponseResult)
	end
	local function resolveTemplateForRobloxComponent(Name, p3)
		-- upvalues: T (ref), GetSduiTemplateStoreModule (upval), SurfaceKey (copy), FFlagSduiErrorPaths (upval), AddSduiErrorContextFieldsFunction (upval), createErrorContextForRCT (copy), SduiLogger (upval), SduiErrors (upval)
		local Entry = T[Name]
		
		if Entry == nil then
			Entry = GetSduiTemplateStoreModule().getTemplateForRobloxComponent(SurfaceKey, Name)
		end
		if Entry == nil then
			local Data = {
				name = Name,
				message = `Backend omitted template for {Name} but it could not be resolved from the surface cache + template store`
			}
			
			if FFlagSduiErrorPaths then
				AddSduiErrorContextFieldsFunction(Data, (createErrorContextForRCT(Name, p3)))
			end
			SduiLogger.reportError(SduiErrors.SduiErrorType.MissingCachedTemplate, Data, SurfaceKey)
		end
		return Entry
	end
	
	local T1 = {}
	local v2 = nil
	local T2 = if FFlagSduiPreloadImageClientHint and not PaginateResponse then {} else nil
	local Enabled = #ParsePageEntriesFromResponseResult > 1
	
	for _, Value in ParsePageEntriesFromResponseResult do
		local Identifier = Value.identifier
		local Text = if (Enabled or FFlagSduiAlwaysCacheWithIdentifier or p2.cacheSingleEntryWithIdentifier) and (Identifier and Identifier ~= "") then `{ConfigCacheKey}_{Identifier}` else ConfigCacheKey
		local ComponentInputData = Value.componentInputData
		local InputDataSignalsForRequest = GetInputDataSignalsForRequestFunction(Text)
		local GetResult = InputDataSignalsForRequest.get(false)
		local EnableStreamingMerge = p2.enableStreamingMerge
		
		if (PaginateResponse or (if FFlagLuaAppEnableSduiHomePage or FFlagSduiStreamingRefreshReplacesInputData then EnableInputDataMerge else EnableStreamingMerge)) and GetResult then
			if ComponentInputData then
				InputDataSignalsForRequest.set((SduiInputDataMergeModule.merge(InputDataSignalsForRequest.get(false), ComponentInputData, MergeStrategy)))
			end
		else
			if FFlagSduiFreshInputDataSignalOnRebuild and SetInputDataSignalsForRequestFunction then
				local Signal, Signal2 = SignalsModule.createSignal(nil)
				InputDataSignalsForRequest = { get = Signal, set = Signal2 }
			end
			InputDataSignalsForRequest.set(ComponentInputData)
		end
		if not (if PaginateResponse then GetResult else (if FFlagLuaAppEnableSduiHomePage or FFlagSduiStreamingRefreshReplacesInputData then EnableInputDataMerge else EnableStreamingMerge) and GetResult) then
			local RobloxComponentType = Value.robloxComponentType
			
			if RobloxComponentType then
				local ResolveTemplateForRobloxComponentResult = if EnableTemplateCache then resolveTemplateForRobloxComponent(RobloxComponentType, if FFlagSduiErrorPaths then Value else nil) else T[RobloxComponentType]
				
				if not ResolveTemplateForRobloxComponentResult then
					if not EnableTemplateCache then
						local Data = {
							name = RobloxComponentType,
							message = `Missing template for robloxComponentType {RobloxComponentType}`
						}
						
						if FFlagSduiErrorPaths then
							AddSduiErrorContextFieldsFunction(Data, (createErrorContextForRCT(RobloxComponentType, Value)))
						end
						SduiLogger.reportError(SduiErrors.SduiErrorType.FailedToMapRobloxComponentToTemplate, Data, SurfaceKey)
					end
					continue
				end
				local Success3, Result3 = pcall(function()
					-- upvalues: CreateBuilderConfigFunction (upval), SurfaceKey (copy), ConfigCacheKey (copy), EnableTemplateCache (copy), resolveTemplateForRobloxComponent (copy), T (ref), FFlagSduiErrorPaths (upval), getTemplateIdForRCT (copy), FFlagSduiSharedLocalizedLiterals (upval), ParseLocalizedLiteralsFromResponseResult (copy), getLocalizedLiteral (upval), GetSduiClientBindingBuilderFunction (upval), ResolveTemplateForRobloxComponentResult (copy), FFlagLuaAppSduiHomePageSupport (upval), Value (copy), InputDataSignalsForRequest (ref), RobloxComponentType (copy), Identifier (copy)
					local BuilderConfig = CreateBuilderConfigFunction({
						appPage = SurfaceKey,
						debugName = ConfigCacheKey,
						getTemplateForRobloxComponent = function(Name)
							-- upvalues: EnableTemplateCache (upval), resolveTemplateForRobloxComponent (upval), T (upval)
							return if EnableTemplateCache then resolveTemplateForRobloxComponent(Name) else T[Name]
						end,
						getTemplateIdForRCT = if FFlagSduiErrorPaths then getTemplateIdForRCT else nil,
						localizedLiterals = if FFlagSduiSharedLocalizedLiterals then nil else ParseLocalizedLiteralsFromResponseResult,
						getLocalizedLiteral = if FFlagSduiSharedLocalizedLiterals then getLocalizedLiteral else nil,
						configKey = ConfigCacheKey
					})
					
					return (GetSduiClientBindingBuilderFunction().buildConfigForComponent(ResolveTemplateForRobloxComponentResult, if FFlagLuaAppSduiHomePageSupport and Value.componentInputDataGetter then Value.componentInputDataGetter else InputDataSignalsForRequest.get, BuilderConfig, nil, nil, nil, nil, if FFlagSduiErrorPaths then RobloxComponentType else nil, if FFlagSduiErrorPaths then Identifier else nil))
				end)
				
				if Success3 then
					if FFlagSduiFreshInputDataSignalOnRebuild and SetInputDataSignalsForRequestFunction then
						if v2 == nil then
							v2 = {}
						end
						v2[Text] = InputDataSignalsForRequest
					end
					if T1[Text] then
						local Data1 = {
							name = RobloxComponentType,
							message = `Existing config found for cacheKey {Text}. Need to specify identifer in page entry for multiple configs`
						}
						
						if FFlagSduiErrorPaths then
							AddSduiErrorContextFieldsFunction(Data1, Result3 and Result3.errorContext)
						end
						SduiLogger.reportError(SduiErrors.SduiErrorType.DuplicateOrMissingIdentifier, Data1, SurfaceKey)
					end
					T1[Text] = {
						config = Result3,
						dataUpdatedTimestamp = os.clock(),
						identifier = Identifier,
						robloxComponentType = RobloxComponentType,
						category = Value.category,
						surfacing = Value.surfacing
					}
					
					if T2 then
						table.insert(T2, Result3)
					end
				else
					local Data = { name = RobloxComponentType, message = `{Result3}` }
					
					if FFlagSduiErrorPaths then
						AddSduiErrorContextFieldsFunction(Data, (createErrorContextForRCT(RobloxComponentType, Value)))
					end
					SduiLogger.reportError(SduiErrors.SduiErrorType.FailedToBuildClientBindingConfig, Data, SurfaceKey)
				end
				if Value.title and T1[Text] then
					T1[Text].title = Value.title
				end
			else
				local Data = {
					message = "Page entry missing robloxComponentType",
					name = ConfigCacheKey
				}
				
				if FFlagSduiErrorPaths then
					local FullName: string? = nil
					
					if Value then
						FullName = SurfaceKey
						local Identifier1 = Value.identifier
						
						if Identifier1 and Identifier1 ~= "" then
							FullName = `{FullName}[{Identifier1}]`
						end
					end
					AddSduiErrorContextFieldsFunction(Data, { rctPath = nil, templateId = nil, fullName = FullName })
				end
				SduiLogger.reportError(SduiErrors.SduiErrorType.FailedToAddTemplates, Data, SurfaceKey)
				continue
			end
		end
		T1[Text] = T1[Text] or {}
		
		if BuildNextPageUrlFunction then
			T1[Text].nextPageUrl = BuildNextPageUrlFunction(Result) or ""
		else
			T1[Text].nextPageUrl = ""
		end
		if BuildNextPagePostBodyFunction then
			local NextPagePostBody = BuildNextPagePostBodyFunction(Result)
			T1[Text].nextPagePostBody = if NextPagePostBody then NextPagePostBody else CryoModule.None
		end
	end
	if FFlagSduiFreshInputDataSignalOnRebuild and (SetInputDataSignalsForRequestFunction and v2) then
		for i, Value1 in v2 do
			SetInputDataSignalsForRequestFunction(ConfigCacheKey, i, Value1)
		end
	end
	if not next(T1) and not PaginateResponse and (not FFlagSduiAllowNoConfigsBuilt or not AllowNoConfigsBuilt) then
		SduiLogger.reportError(SduiErrors.SduiErrorType.NoComponentConfigsBuilt, {
			name = ConfigCacheKey,
			message = `No configs built when handling proto response for {ConfigCacheKey}`
		}, SurfaceKey)
	end
	LoadTimer.logSduiTreeBuildEnd()
	
	local function getTemplateForRobloxComponent(Name)
		-- upvalues: EnableTemplateCache (copy), resolveTemplateForRobloxComponent (copy), T (ref)
		return if EnableTemplateCache then resolveTemplateForRobloxComponent(Name) else T[Name]
	end
	
	local function getKnownTemplates()
		-- upvalues: T (ref), EnableTemplateCache (copy), GetSduiTemplateStoreModule (upval), SurfaceKey (copy)
		local List = {}
		
		for _, Value in T do
			table.insert(List, Value)
		end
		if EnableTemplateCache then
			local SduiTemplateStoreModule = GetSduiTemplateStoreModule()
			
			for _, Value1 in SduiTemplateStoreModule.getCachedRobloxComponentToTemplateId(SurfaceKey) do
				local Template = SduiTemplateStoreModule.getTemplate(Value1)
				
				if Template ~= nil then
					table.insert(List, Template)
				end
			end
		end
		return List
	end
	
	LoadTimer.logSduiClientHintsBegin()
	local Success4, Result4 = pcall(function()
		-- upvalues: ProcessClientHintsModule (upval), ParsePageEntriesFromResponseResult (copy), getTemplateForRobloxComponent (copy), getKnownTemplates (copy), T2 (copy), ConfigCacheKey (copy), SurfaceKey (copy)
		ProcessClientHintsModule({
			pageEntries = ParsePageEntriesFromResponseResult,
			getTemplateForRobloxComponent = getTemplateForRobloxComponent,
			getKnownTemplates = getKnownTemplates,
			builtConfigs = if T2 and #T2 > 0 then T2 else nil,
			configKey = ConfigCacheKey,
			surfaceKey = SurfaceKey
		})
	end)
	LoadTimer.logSduiClientHintsEnd()
	
	if not Success4 then
		SduiLogger.reportError(SduiErrors.SduiErrorType.FailedToProcessClientHints, { name = ConfigCacheKey, message = Result4 }, SurfaceKey)
	end
	return T1, Result
end