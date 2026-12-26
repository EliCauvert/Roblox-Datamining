-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 18.6ms ]]

local Parent = script.Parent.Parent
local _ = require(Parent.util.Types)
local ValidationEnumsModule = require(Parent.validationSystem.ValidationEnums)
local ValidationModuleLoaderModule = require(Parent.validationSystem.ValidationModuleLoader)
local ConstantsModule = require(Parent.Constants)
local ValidationTestWrapperModule = require(Parent.validationSystem.ValidationTestWrapper)
local FetchAllDesiredDataModule = require(Parent.validationSystem.dataFetchModules.FetchAllDesiredData)
local FetchContentIdsModule = require(Parent.validationSystem.dataFetchModules.FetchContentIds)
local GetUploadCategoryModule = require(Parent.util.getUploadCategory)
local RecreateSceneFromEditablesModule = require(Parent.util.RecreateSceneFromEditables)
local StripMeshFromGltfModule = require(Parent.util.stripMeshFromGltf)
local ErrorSourceStringsModule = require(Parent.validationSystem.ErrorSourceStrings)
local R15plusUtilsModule = require(Parent.util.R15plusUtils)
local ResetPhysicsDataModule = require(Parent.util.resetPhysicsData)
local GetFFlagDebugAllowHRDUploadOnBundleBackendModule = require(Parent.flags.getFFlagDebugAllowHRDUploadOnBundleBackend)
local GetEngineFeatureEngineUGCValidateInstanceTreesEquivalentModule = require(Parent.flags.getEngineFeatureEngineUGCValidateInstanceTreesEquivalent)
local GetFFlagUGCValidationAllowFullVaasModule = require(Parent.flags.getFFlagUGCValidationAllowFullVaas)
local GetFFlagUGCValidateAQSRequiresOnlySummaryModule = require(Parent.flags.getFFlagUGCValidateAQSRequiresOnlySummary)
local GetFFlagDebugUGCDisableAssetQualityChecksModule = require(Parent.flags.getFFlagDebugUGCDisableAssetQualityChecks)
local GetEngineFeatureEngineDebugUGCValidationViaLocalRCCModule = require(Parent.flags.getEngineFeatureEngineDebugUGCValidationViaLocalRCC)
local GetEngineFeatureEngineUGCValidateEmoteAnimationExportModule = require(Parent.flags.getEngineFeatureEngineUGCValidateEmoteAnimationExport)
local HttpService = game:GetService("HttpService")
local TelemetryService = game:GetService("TelemetryService")
local RunService = game:GetService("RunService")
local AssetQualityService = game:GetService("AssetQualityService")
game:DefineFastInt("FullValidationTelemetryThrottleHundrethsPercent", 10000)
local RbxAnalyticsService = game:GetService("RbxAnalyticsService")
local Data = {
	eventName = "UgcFullValidationFinished",
	description = "Report result of ugc validation suite",
	links = "https://create.roblox.com/docs/art/validation-errors",
	backends = { "EventIngest" },
	throttlingPercentage = game:GetFastInt("FullValidationTelemetryThrottleHundrethsPercent"),
	lastUpdated = { 26, 9, 4 }
}
local GetFFlagDebugUGCValidationPrintNewStructureResultsModule = require(Parent.flags.getFFlagDebugUGCValidationPrintNewStructureResults)
local GetFIntUGCValidationFetchQualityMaxRetryModule = require(Parent.flags.getFIntUGCValidationFetchQualityMaxRetry)
local GetEngineFeatureEngineAssetQualityV2SummaryFromUrlModule = require(Parent.flags.getEngineFeatureEngineAssetQualityV2SummaryFromUrl)
local GetFIntUGCValidationFetchQualityRetryDelayMsModule = require(Parent.flags.getFIntUGCValidationFetchQualityRetryDelayMs)
local Set = { Publish = true, Backend = true, Internal = true }
local Set1 = { InExpServer = true, InExpClient = true }
local Data1 = {
	Toolbox = ValidationEnumsModule.ConsumerEnv.Studio,
	AutoSetup = ValidationEnumsModule.ConsumerEnv.Studio,
	Publish = ValidationEnumsModule.ConsumerEnv.Backend,
	Backend = ValidationEnumsModule.ConsumerEnv.Backend,
	Internal = ValidationEnumsModule.ConsumerEnv.Backend,
	InExpServer = ValidationEnumsModule.ConsumerEnv.IEC,
	InExpClient = ValidationEnumsModule.ConsumerEnv.IEC
}
local AssetQualityFetchStatus = ValidationEnumsModule.AssetQualityFetchStatus
local Set2 = if GetEngineFeatureEngineDebugUGCValidationViaLocalRCCModule() then {
	[ValidationEnumsModule.ValidationModule.DescendantIdsAllowed] = true,
	[ValidationEnumsModule.ValidationModule.DescendantIdsPublished] = true
} else nil

local function initRunVariables(Value, ConsumerConfig)
	-- upvalues: ValidationModuleLoaderModule (copy), GetFFlagDebugUGCDisableAssetQualityChecksModule (copy), GetFFlagUGCValidateAQSRequiresOnlySummaryModule (copy), RecreateSceneFromEditablesModule (copy)
	local Names = {}
	local T = {}
	local T1 = {}
	local SkipModules = ConsumerConfig.skipModules
	
	for Name, AllModule in ValidationModuleLoaderModule.allModules do
		if not SkipModules[Name] and (not GetFFlagDebugUGCDisableAssetQualityChecksModule() or not ConsumerConfig.skipAssetQualityChecks or not AllModule.isAssetQualityModule) and (table.find(AllModule.categories, Value) and (AllModule.fflag() or AllModule.shadowFlag())) then
			local Inverted: boolean = AllModule.shadowFlag() and not AllModule.fflag()
			
			for _, Value1 in AllModule.requiredData do
				T1[Value1] = true
			end
			for _, Value2 in AllModule.conditionalData do
				T1[Value2] = true
			end
			local IsAssetQualityModule = AllModule.isAssetQualityModule
			
			if IsAssetQualityModule then
				table.insert(Names, Name)
			end
			local Prereqs = {}
			
			for _, PrereqTest in AllModule.prereqTests do
				Prereqs[PrereqTest] = true
			end
			T[Name] = {
				name = Name,
				prereqs = Prereqs,
				postreqs = {},
				isQuality = IsAssetQualityModule,
				isShadow = Inverted
			}
		end
	end
	if GetFFlagUGCValidateAQSRequiresOnlySummaryModule() and #Names > 0 and ConsumerConfig.aqFetchStage == "scene" then
		for _, Value3 in RecreateSceneFromEditablesModule.requiredData do
			T1[Value3] = true
		end
	end
	for i, Value4 in T do
		for i1, _ in Value4.prereqs do
			if T[i1] == nil then
				error(string.format("%s is needed for %s to run, but is not an included test", i1, i))
			end
			table.insert(T[i1].postreqs, i)
		end
	end
	return Names, T, T1
end

local function fetchQualityResults(p1, DesiredQualityChecks)
	-- upvalues: AssetQualityService (copy), AssetQualityFetchStatus (copy), GetFFlagUGCValidateAQSRequiresOnlySummaryModule (copy), RecreateSceneFromEditablesModule (copy), FetchAllDesiredDataModule (copy), GetEngineFeatureEngineUGCValidateEmoteAnimationExportModule (copy), ValidationEnumsModule (copy), StripMeshFromGltfModule (copy), GetFIntUGCValidationFetchQualityRetryDelayMsModule (copy), GetFIntUGCValidationFetchQualityMaxRetryModule (copy), GetEngineFeatureEngineAssetQualityV2SummaryFromUrlModule (copy), GetFFlagUGCValidationAllowFullVaasModule (copy), HttpService (copy), GetFFlagDebugUGCValidationPrintNewStructureResultsModule (copy)
	if not AssetQualityService then
		p1.aqsFetchMetrics.fetchStatus = AssetQualityFetchStatus.assetQualityFetchFailure
		p1.aqsFetchMetrics.fetchFailureReason = "Not enabled"
		
		return
	end
	local FetchFailureReason = nil
	local AssetQualityGltfFromInstanceAsync = nil
	local ModelForGltfExport = nil
	local Success = nil
	
	if p1.consumerConfig.aqFetchStage == "scene" then
		Success, FetchFailureReason = pcall(function()
			-- upvalues: GetFFlagUGCValidateAQSRequiresOnlySummaryModule (upval), RecreateSceneFromEditablesModule (upval), p1 (copy), FetchAllDesiredDataModule (upval), ModelForGltfExport (ref), AssetQualityGltfFromInstanceAsync (ref), AssetQualityService (upval)
			if GetFFlagUGCValidateAQSRequiresOnlySummaryModule() then
				for _, Value in RecreateSceneFromEditablesModule.requiredData do
					if p1[Value] == FetchAllDesiredDataModule.DATA_FETCH_FAILURE then
						error(`Missing scene data: {Value}`)
					end
				end
			end
			ModelForGltfExport = RecreateSceneFromEditablesModule.createModelForGltfExport(p1)
			AssetQualityGltfFromInstanceAsync = AssetQualityService:GenerateAssetQualityGltfFromInstanceAsync(ModelForGltfExport)
		end)
		
		if GetEngineFeatureEngineUGCValidateEmoteAnimationExportModule() and Success and AssetQualityGltfFromInstanceAsync and p1.uploadCategory == ValidationEnumsModule.UploadCategory.EMOTE_ANIMATION then
			local Success1, Result = pcall(StripMeshFromGltfModule, AssetQualityGltfFromInstanceAsync)
			
			if Success1 then
				AssetQualityGltfFromInstanceAsync = Result
			end
		end
	else
		if p1.consumerConfig.aqFetchStage == "gltf" then
			AssetQualityGltfFromInstanceAsync = p1.consumerConfig.aqFetchData
		end
		Success = true
	end
	if Success then
		local FIntUGCValidationFetchQualityRetryDelayMsModule: number = GetFIntUGCValidationFetchQualityRetryDelayMsModule()
		
		for i = 1, 1 + GetFIntUGCValidationFetchQualityMaxRetryModule() do
			if i > 1 and FIntUGCValidationFetchQualityRetryDelayMsModule > 0 then
				task.wait(FIntUGCValidationFetchQualityRetryDelayMsModule / 1000)
			end
			Success, FetchFailureReason = pcall(function()
				-- upvalues: p1 (copy), i (copy), GetEngineFeatureEngineAssetQualityV2SummaryFromUrlModule (upval), GetFFlagUGCValidationAllowFullVaasModule (upval), AssetQualityService (upval), DesiredQualityChecks (copy), AssetQualityGltfFromInstanceAsync (ref), HttpService (upval)
				p1.aqsFetchMetrics.fetchAttemptCount = i
				local ClockTime = os.clock()
				local AssetQualitySummaryFromJobIdV2Async = nil
				
				if p1.consumerConfig.aqFetchStage == "jobId" then
					local AqJobId = if GetEngineFeatureEngineAssetQualityV2SummaryFromUrlModule() then p1.consumerConfig.aqJobId else p1.consumerConfig.aqFetchData
					AssetQualitySummaryFromJobIdV2Async = if GetFFlagUGCValidationAllowFullVaasModule() and AqJobId ~= nil and AqJobId ~= "" then AssetQualityService:FetchAssetQualitySummaryFromJobIdV2Async(AqJobId, DesiredQualityChecks) else AssetQualityService:FetchAssetQualitySummaryFromJobIdAsync(AqJobId, DesiredQualityChecks)
				else
					AssetQualitySummaryFromJobIdV2Async = if p1.consumerConfig.aqFetchStage == "summaryUrl" then AssetQualityService:FetchAssetQualitySummaryFromUrlAsync(p1.consumerConfig.aqSummaryUrl, p1.consumerConfig.aqJobId, DesiredQualityChecks) else AssetQualityService:FetchAssetQualitySummaryFromGltfAsync(AssetQualityGltfFromInstanceAsync, DesiredQualityChecks)
				end
				local ScaledClockTime = 1000 * (os.clock() - ClockTime)
				p1.aqsFetchMetrics.visualizationUrl = AssetQualitySummaryFromJobIdV2Async.visualizationUrl
				p1.aqsFetchMetrics.fetchTimeMs = ScaledClockTime
				p1.aqsFetchMetrics.aqJobId = AssetQualitySummaryFromJobIdV2Async.aqJobId
				p1.aqsSummaryData = HttpService:JSONDecode(AssetQualitySummaryFromJobIdV2Async.rawJson)
			end)
			
			if Success then break end
		end
	end
	if Success then
		p1.aqsFetchMetrics.fetchStatus = AssetQualityFetchStatus.assetQualityFetchSuccess
		
		if GetFFlagDebugUGCValidationPrintNewStructureResultsModule() then
			print(string.format("AQS fetch success: aqJobId=%s attempts=%d fetchTimeMs=%d", p1.aqsFetchMetrics.aqJobId or "", p1.aqsFetchMetrics.fetchAttemptCount or 0, p1.aqsFetchMetrics.fetchTimeMs or 0))
			print(p1.aqsSummaryData)
		end
	else
		p1.aqsFetchMetrics.fetchFailureReason = FetchFailureReason
		p1.aqsSummaryData = FetchAllDesiredDataModule.DATA_FETCH_FAILURE
		p1.aqsFetchMetrics.fetchStatus = AssetQualityFetchStatus.assetQualityFetchFailure
		
		if GetFFlagDebugUGCValidationPrintNewStructureResultsModule() then
			print("AQS fetch failure:", FetchFailureReason)
		end
	end
	if ModelForGltfExport then
		ModelForGltfExport:Destroy()
	end
end

local function getNextLayer(List, Enabled)
	local List1 = {}
	
	for i, Value in List do
		if next(Value.prereqs) == nil and (Enabled or not Value.isQuality) then
			table.insert(List1, i)
		end
	end
	return List1
end

local function populateRelevantSourceStrings(p2)
	-- upvalues: ErrorSourceStringsModule (copy)
	local function capture(Text: string)
		-- upvalues: ErrorSourceStringsModule (upval), p2 (copy)
		local v1 = Text:split(".")
		local Value = ErrorSourceStringsModule.Values[v1[#v1]]
		
		if Value then
			p2.relevantSourceStrings[Text] = Value
		end
	end
	
	for _, Value in p2.failureMap do
		for _, Value2 in Value do
			local FailureStringKey: string = Value2.failureStringKey
			local v1 = FailureStringKey:split(".")
			local Value1 = ErrorSourceStringsModule.Values[v1[#v1]]
			
			if Value1 then
				p2.relevantSourceStrings[FailureStringKey] = Value1
			end
		end
	end
	for _, Value3 in p2.warningMap do
		for _, Value5 in Value3 do
			local FailureStringKey: string = Value5.failureStringKey
			local v2 = FailureStringKey:split(".")
			local Value4 = ErrorSourceStringsModule.Values[v2[#v2]]
			
			if Value4 then
				p2.relevantSourceStrings[FailureStringKey] = Value4
			end
		end
	end
end

local function getDebugLabel(p3) --[[ Line: 329 | Recovered 2 calls inlined by the compiler ]]
	local UploadEnum = p3.uploadEnum
	
	return if UploadEnum.assetType then UploadEnum.assetType.Name elseif UploadEnum.bundleType then UploadEnum.bundleType.Name else "?"
end

local function reportFullResult(p3, p4, ScaledClockTime)
	-- upvalues: AssetQualityFetchStatus (copy), RbxAnalyticsService (copy), GetFFlagUGCValidationAllowFullVaasModule (copy), TelemetryService (copy), Data (copy), GetFFlagDebugUGCValidationPrintNewStructureResultsModule (copy), getDebugLabel (copy)
	local IsNotFetchStatusMatch = p4.aqsFetchMetrics.fetchStatus ~= AssetQualityFetchStatus.assetQualityFetchNA
	local CustomFields = {
		validationJobId = p4.jobId,
		bundleJobId = p4.consumerConfig.telemetryBundleId,
		rootInstanceId = p4.consumerConfig.telemetryRootId,
		studioSid = RbxAnalyticsService:GetSessionId(),
		clientId = RbxAnalyticsService:GetClientId(),
		placeId = game.PlaceId,
		validationSource = p4.consumerConfig.source,
		assetType = p4.uploadEnum.assetType and p4.uploadEnum.assetType.Value or 0,
		bundleType = p4.uploadEnum.bundleType and p4.uploadEnum.bundleType.Value or 0,
		numFailures = p3.numFailures,
		passed = p3.pass,
		durationMs = ScaledClockTime,
		uploadCategory = p4.uploadCategory,
		aqFetchStatus = p4.aqsFetchMetrics.fetchStatus,
		aqFetchAttemptCount = IsNotFetchStatusMatch and p4.aqsFetchMetrics.fetchAttemptCount or 0,
		aqFetchTimeMs = IsNotFetchStatusMatch and p4.aqsFetchMetrics.fetchTimeMs or 0,
		aqFetchFailureReason = IsNotFetchStatusMatch and p4.aqsFetchMetrics.fetchFailureReason or "",
		aqJobId = p4.aqsFetchMetrics.aqJobId or ""
	}
	
	if GetFFlagUGCValidationAllowFullVaasModule() then
		CustomFields.isVaas = p4.consumerConfig.isVaaS or false
		CustomFields.aqFetchStage = p4.consumerConfig.aqFetchStage
	end
	TelemetryService:LogEvent(Data, { customFields = CustomFields })
	
	if GetFFlagDebugUGCValidationPrintNewStructureResultsModule() then
		print(string.format("==== %s Validation end ==== pass=%s numFailures=%d numWarnings=%d durationMs=%d", getDebugLabel(p4), tostring(p3.pass), p3.numFailures, p3.numWarnings, ScaledClockTime))
		
		for i, Value in p3.failureMap do
			for _, Value1 in Value do
				print(string.format("  FAIL %s: %s @ %s", i, Value1.failureStringKey, if Value1.instancePath == "" then "<root>" else Value1.instancePath))
			end
		end
		print(p3)
	end
end

local function updateResultData(p5, p6, p7, _, EnforceShadowValidations)
	-- upvalues: ValidationEnumsModule (copy)
	local ValidationEnum = p7.validationEnum
	
	if EnforceShadowValidations or not p6[ValidationEnum].isShadow then
		p5.states[ValidationEnum] = p7.status
		
		if p7.status ~= ValidationEnumsModule.Status.PASS then
			p5.pass = false
			p5.numFailures += math.max(1, #p7.failures)
		end
		if #p7.failures > 0 then
			p5.failureMap[ValidationEnum] = p7.failures
		end
		if #p7.warnings > 0 then
			p5.warningMap[ValidationEnum] = p7.warnings
			p5.numWarnings += #p7.warnings
		end
		if p7.status == ValidationEnumsModule.Status.ERROR then
			p5.ranIntoInternalError = true
		end
	end
	for _, Postreq in p6[ValidationEnum].postreqs do
		p6[Postreq].prereqs[ValidationEnum] = nil
	end
	p6[ValidationEnum] = nil
end

local function createConsumerConfigWithDefaults(Tbl)
	-- upvalues: Set2 (copy), Data1 (copy), GetFFlagUGCValidationAllowFullVaasModule (copy), ValidationEnumsModule (copy), GetEngineFeatureEngineAssetQualityV2SummaryFromUrlModule (copy)
	local Copy = table.clone(Tbl)
	
	if Copy.enforceR15FolderStructure == nil then
		Copy.enforceR15FolderStructure = true
	end
	if Copy.enforceShadowValidations == nil then
		Copy.enforceShadowValidations = false
	end
	Copy.telemetryBundleId = Copy.telemetryBundleId or ""
	Copy.telemetryRootId = Copy.telemetryRootId or ""
	Copy.preloadedEditableMeshes = Copy.preloadedEditableMeshes or {}
	Copy.preloadedEditableImages = Copy.preloadedEditableImages or {}
	Copy.preloadedHsrAssets = Copy.preloadedHsrAssets or {}
	Copy.preloadedCurveAnimations = Copy.preloadedCurveAnimations or {}
	Copy.skipModules = Copy.skipModules or {}
	
	if Set2 then
		Copy.skipModules = table.clone(Copy.skipModules)
		
		for i in Set2 do
			Copy.skipModules[i] = true
		end
	end
	Copy.skipAssetQualityChecks = Copy.skipAssetQualityChecks or false
	Copy.skipPhysicsDataReset = Copy.skipPhysicsDataReset or false
	Copy.isVaaS = Copy.isVaaS or false
	Copy.consumerEnv = Data1[Copy.source]
	assert(Copy.consumerEnv ~= nil, `unknown consumer source: {tostring(Copy.source)}`)
	
	if GetFFlagUGCValidationAllowFullVaasModule() and Copy.isVaaS then
		Copy.validationEnv = ValidationEnumsModule.ValidationEnv.Backend
	else
		Copy.validationEnv = Copy.consumerEnv
	end
	Copy.backendConfigs = Copy.backendConfigs or {}
	Copy.iecConfigs = Copy.iecConfigs or {}
	Copy.aqFetchStage = Copy.aqFetchStage or "scene"
	Copy.aqFetchData = Copy.aqFetchData or ""
	local AqFetchData = Copy.aqFetchData
	
	if GetEngineFeatureEngineAssetQualityV2SummaryFromUrlModule() then
		Copy.aqJobId = Copy.aqJobId or ""
		Copy.aqSummaryUrl = Copy.aqSummaryUrl or ""
		
		if Copy.aqFetchStage == "jobId" then
			AqFetchData = Copy.aqJobId
		elseif Copy.aqFetchStage == "summaryUrl" then
			AqFetchData = Copy.aqSummaryUrl
		end
	else
		assert(Copy.aqFetchStage ~= "summaryUrl", "aqFetchStage \"summaryUrl\" requires EngineAssetQualityV2SummaryFromUrl")
	end
	assert((Copy.aqFetchStage == "scene") == (AqFetchData == ""), `aqFetchData/aqJobId/aqSummaryUrl (per stage) must be non-empty iff aqFetchStage is not "scene" (got stage="{Copy.aqFetchStage}")`)
	
	return Copy
end

local function runValidationOnRootInstance(p8)
	-- upvalues: GetFFlagDebugUGCValidationPrintNewStructureResultsModule (copy), GetFFlagUGCValidationAllowFullVaasModule (copy), GetUploadCategoryModule (copy), initRunVariables (copy), AssetQualityFetchStatus (copy), GetEngineFeatureEngineAssetQualityV2SummaryFromUrlModule (copy), ValidationTestWrapperModule (copy), ValidationEnumsModule (copy), updateResultData (copy), populateRelevantSourceStrings (copy), reportFullResult (copy), FetchContentIdsModule (copy), ResetPhysicsDataModule (copy), Set (copy), FetchAllDesiredDataModule (copy), RunService (copy), fetchQualityResults (copy), getNextLayer (copy), Set1 (copy), getDebugLabel (copy)
	local ClockTime = os.clock()
	local RootInstance = p8.rootInstance
	local AssetType = p8.uploadEnum.assetType
	local BundleType = p8.uploadEnum.bundleType
	local ConsumerConfig = p8.consumerConfig
	
	if GetFFlagDebugUGCValidationPrintNewStructureResultsModule() then
		print(string.format("==== %s Validation begin ==== jobId=%s source=%s", getDebugLabel(p8), p8.jobId, p8.consumerConfig.source))
	end
	local Data = {
		pass = true,
		numFailures = 0,
		numWarnings = 0,
		ranIntoInternalError = false,
		aqJobId = "",
		validationJobId = p8.jobId,
		telemetryBundleId = if GetFFlagUGCValidationAllowFullVaasModule() then ConsumerConfig.telemetryBundleId else nil,
		states = {},
		failureMap = {},
		warningMap = {},
		relevantSourceStrings = {}
	}
	local UploadCategoryModule = GetUploadCategoryModule(RootInstance, AssetType, BundleType)
	local InitRunVariablesResult, InitRunVariablesResult2, InitRunVariablesResult3 = initRunVariables(UploadCategoryModule, ConsumerConfig)
	p8.uploadCategory = UploadCategoryModule
	p8.aqsFetchMetrics = {
		fetchStatus = AssetQualityFetchStatus.assetQualityFetchNA,
		aqJobId = if GetEngineFeatureEngineAssetQualityV2SummaryFromUrlModule() then ConsumerConfig.aqJobId elseif ConsumerConfig.aqFetchStage == "jobId" then ConsumerConfig.aqFetchData else nil
	}
	updateResultData(Data, InitRunVariablesResult2, ValidationTestWrapperModule(ValidationEnumsModule.ValidationModule.ExpectedRootSchema, p8, Data.states), p8.jobId, ConsumerConfig.enforceShadowValidations)
	
	if Data.states[ValidationEnumsModule.ValidationModule.ExpectedRootSchema] ~= ValidationEnumsModule.Status.PASS then
		populateRelevantSourceStrings(Data)
		Data.aqJobId = p8.aqsFetchMetrics.aqJobId or ""
		reportFullResult(Data, p8, -1)
		
		return Data
	end
	local DescendantIdsPublished = ValidationEnumsModule.ValidationModule.DescendantIdsPublished
	
	if InitRunVariablesResult2[DescendantIdsPublished] then
		p8.contentIds = FetchContentIdsModule.getData(p8)
		updateResultData(Data, InitRunVariablesResult2, ValidationTestWrapperModule(DescendantIdsPublished, p8, Data.states), p8.jobId, ConsumerConfig.enforceShadowValidations)
		local State = Data.states[DescendantIdsPublished]
		
		if State ~= nil and State ~= ValidationEnumsModule.Status.PASS then
			populateRelevantSourceStrings(Data)
			Data.aqJobId = p8.aqsFetchMetrics.aqJobId or ""
			reportFullResult(Data, p8, 1000 * (os.clock() - ClockTime))
			
			return Data
		end
	end
	if GetFFlagUGCValidationAllowFullVaasModule() and p8.consumerConfig.consumerEnv == ValidationEnumsModule.ConsumerEnv.Backend then
		ResetPhysicsDataModule({ p8.rootInstance }, {
			isServer = true,
			bypassFlags = {
				skipPhysicsDataReset = p8.consumerConfig.skipPhysicsDataReset
			}
		})
	end
	local Entry = Set[ConsumerConfig.source] or ConsumerConfig.validationEnv == ValidationEnumsModule.ValidationEnv.Backend
	FetchAllDesiredDataModule.storeDesiredData(p8, InitRunVariablesResult3)
	
	if #InitRunVariablesResult > 0 then
		p8.aqsFetchMetrics.fetchStatus = AssetQualityFetchStatus.assetQualityFetchInProgress
		
		if Entry then
			RunService:Run()
			fetchQualityResults(p8, InitRunVariablesResult)
			RunService:Pause()
		else
			task.spawn(fetchQualityResults, p8, InitRunVariablesResult)
		end
	end
	while next(InitRunVariablesResult2) ~= nil do
		local IsFetchStatusMatch = p8.aqsFetchMetrics.fetchStatus == AssetQualityFetchStatus.assetQualityFetchInProgress
		local NextLayer = getNextLayer(InitRunVariablesResult2, not IsFetchStatusMatch)
		
		if #NextLayer == 0 and not IsFetchStatusMatch then
			error("Impossible to complete all layers")
		end
		for _, Value in NextLayer do
			updateResultData(Data, InitRunVariablesResult2, ValidationTestWrapperModule(Value, p8, Data.states), p8.jobId, ConsumerConfig.enforceShadowValidations)
			
			if Set1[ConsumerConfig.source] and not Entry then
				task.wait()
			end
		end
		if IsFetchStatusMatch and not Entry then
			task.wait()
		end
	end
	populateRelevantSourceStrings(Data)
	Data.aqJobId = p8.aqsFetchMetrics.aqJobId or ""
	reportFullResult(Data, p8, 1000 * (os.clock() - ClockTime))
	
	return Data
end

local function getRootInstance(Entry)
	-- upvalues: ConstantsModule (copy)
	if #Entry == 0 then
		return nil
	end
	for _, Value in Entry do
		if Value.Name == ConstantsModule.FOLDER_NAMES.R15ArtistIntent then
			return Value
		end
	end
	return Entry[1]
end

local function findFolderByName(Entry, Name, p9)
	for _, Value in Entry do
		if Value.Name == Name then
			return Value
		end
	end
	return if p9 then Entry[1] else nil
end

local function synthesizeRootFromFolders(EntrypointInput, R15ArtistIntent, Enabled)
	local Folder = Instance.new("Folder")
	local Object = nil
	local Flag = nil
	
	for _, Value in EntrypointInput do
		local AllSelectedInstances = Value.allSelectedInstances
		Flag = false
		
		for _, AllSelectedInstance in AllSelectedInstances do
			if AllSelectedInstance.Name == R15ArtistIntent then
				Object = AllSelectedInstance
				Flag = true
				break
			end
		end
		if not Flag then
			Object = if Enabled then AllSelectedInstances[1] else nil
		end
		if Object ~= nil then
			if Object:IsA("Folder") or Object:IsA("Model") then
				for _, Child in Object:GetChildren() do
					Child:Clone().Parent = Folder
				end
			else
				Object:Clone().Parent = Folder
			end
		end
	end
	return Folder
end

return {
	ValidateAsset = function(Entry, AssetType, p10)
		-- upvalues: HttpService (copy), ConstantsModule (copy), GetEngineFeatureEngineUGCValidateInstanceTreesEquivalentModule (copy), createConsumerConfigWithDefaults (copy), runValidationOnRootInstance (copy)
		local Data = {
			jobId = HttpService:GenerateGUID(),
			entrypointInput = Entry
		}
		local RootInstance = nil
		
		if #Entry == 0 then
			RootInstance = nil
		else
			local Flag = false
			
			for _, Value in Entry do
				if Value.Name == ConstantsModule.FOLDER_NAMES.R15ArtistIntent then
					RootInstance = Value
					Flag = true
					break
				end
			end
			if not Flag then
				RootInstance = Entry[1]
			end
		end
		Data.rootInstance = RootInstance
		local R15LegacyDuplicateRoot = nil
		
		if GetEngineFeatureEngineUGCValidateInstanceTreesEquivalentModule() then
			local R15Fixed = ConstantsModule.FOLDER_NAMES.R15Fixed
			R15LegacyDuplicateRoot = nil
			
			for _, Value in Entry do
				if Value.Name == R15Fixed then
					R15LegacyDuplicateRoot = Value
					break
				end
			end
		else
			R15LegacyDuplicateRoot = nil
		end
		Data.r15LegacyDuplicateRoot = R15LegacyDuplicateRoot
		Data.uploadEnum = { assetType = AssetType }
		Data.consumerConfig = createConsumerConfigWithDefaults(p10)
		Data.hsrAssets = {}
		
		return (runValidationOnRootInstance(Data))
	end,
	ValidateFinalizedBundle = function(EntrypointInput, BundleType, p11)
		-- upvalues: GetFFlagDebugAllowHRDUploadOnBundleBackendModule (copy), R15plusUtilsModule (copy), ConstantsModule (copy), GetEngineFeatureEngineUGCValidateInstanceTreesEquivalentModule (copy), synthesizeRootFromFolders (copy), HttpService (copy), createConsumerConfigWithDefaults (copy), runValidationOnRootInstance (copy)
		if GetFFlagDebugAllowHRDUploadOnBundleBackendModule() then
			R15plusUtilsModule.setIsBackendBundleUpload(p11.source == "Publish" or p11.source == "Backend")
		end
		local R15LegacyDuplicateRoot = nil
		local Model1 = nil
		
		if BundleType == Enum.BundleType.Animations then
			local Model = Instance.new("Model")
			local Object = nil
			local Flag = nil
			
			for _, Value in EntrypointInput do
				local AllSelectedInstances = Value.allSelectedInstances
				
				if #AllSelectedInstances == 0 then
					Object = nil
				else
					Flag = false
					
					for _, AllSelectedInstance in AllSelectedInstances do
						if AllSelectedInstance.Name == ConstantsModule.FOLDER_NAMES.R15ArtistIntent then
							Object = AllSelectedInstance
							Flag = true
							break
						end
					end
					if not Flag then
						Object = AllSelectedInstances[1]
					end
				end
				if Object ~= nil then
					Object:Clone().Parent = Model
				end
			end
			Model1 = Model
		elseif GetEngineFeatureEngineUGCValidateInstanceTreesEquivalentModule() then
			Model1 = synthesizeRootFromFolders(EntrypointInput, ConstantsModule.FOLDER_NAMES.R15ArtistIntent, true)
			R15LegacyDuplicateRoot = synthesizeRootFromFolders(EntrypointInput, ConstantsModule.FOLDER_NAMES.R15Fixed, true)
		else
			local Folder = Instance.new("Folder")
			local Object = nil
			local Flag1 = nil
			
			for _, Value1 in EntrypointInput do
				local AllSelectedInstances = Value1.allSelectedInstances
				
				if #AllSelectedInstances == 0 then
					Object = nil
				else
					Flag1 = false
					
					for _, AllSelectedInstance in AllSelectedInstances do
						if AllSelectedInstance.Name == ConstantsModule.FOLDER_NAMES.R15ArtistIntent then
							Object = AllSelectedInstance
							Flag1 = true
							break
						end
					end
					if not Flag1 then
						Object = AllSelectedInstances[1]
					end
				end
				if Object ~= nil then
					if Object:IsA("Folder") or Object:IsA("Model") then
						for _, Child in Object:GetChildren() do
							Child:Clone().Parent = Folder
						end
					else
						Object:Clone().Parent = Folder
					end
				end
			end
			Model1 = Folder
		end
		local RunValidationOnRootInstanceResult = runValidationOnRootInstance({
			jobId = HttpService:GenerateGUID(),
			entrypointInput = EntrypointInput,
			rootInstance = Model1,
			r15LegacyDuplicateRoot = R15LegacyDuplicateRoot,
			uploadEnum = { bundleType = BundleType },
			consumerConfig = createConsumerConfigWithDefaults(p11),
			hsrAssets = {}
		})
		
		if GetFFlagDebugAllowHRDUploadOnBundleBackendModule() then
			R15plusUtilsModule.setIsBackendBundleUpload(false)
		end
		return RunValidationOnRootInstanceResult
	end
}