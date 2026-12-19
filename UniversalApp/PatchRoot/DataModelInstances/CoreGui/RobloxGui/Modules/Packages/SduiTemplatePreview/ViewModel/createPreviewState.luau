local Parent = script:FindFirstAncestor("SduiTemplatePreview").Parent
local CreateSignalMapModule = require(Parent.Data.createSignalMap)
local SignalsModule = require(Parent.Signals)
local GetContentSourcesModule = require(Parent.SduiBuilder.getContentSources)
local GetLocalizationStoreFunction = require(Parent.Localization.createLocalizationStore).getLocalizationStore
local ErrorCollectorModule = require(script.Parent.Parent.ErrorCollector)
local HubJsonReadsModule = require(script.Parent.Parent.HubJsonReads)
local MappingResolverModule = require(script.Parent.Parent.MappingResolver)
local PreviewDataModule = require(script.Parent.Parent.PreviewData)
local PreviewEntriesModule = require(script.Parent.Parent.PreviewEntries)
local PreviewKeysModule = require(script.Parent.Parent.PreviewKeys)
local PreviewPayloadModule = require(script.Parent.Parent.PreviewPayload)
local PreviewTranslationsModule = require(script.Parent.Parent.PreviewTranslations)
local TemplateDecodingModule = require(script.Parent.Parent.TemplateDecoding)
local TemplateInspectorModule = require(script.Parent.Parent.TemplateInspector)
local config = { entryIndex = 1, inputs = {} }
local Frozen = table.freeze({})
local Frozen1 = table.freeze({})
local Frozen2 = table.freeze({})
local Frozen3 = table.freeze({})
local Frozen4 = table.freeze({})
local Frozen5 = table.freeze({})
local t = {}

local function localizedText(p1)
	-- upvalues: GetLocalizationStoreFunction (copy)
	return GetLocalizationStoreFunction().getText(p1)(false)
end

local function defaultIdPathOf(p1)
	-- upvalues: GetContentSourcesModule (copy)
	local HydrationSource = GetContentSourcesModule.getHydrationSource(p1)
	
	return if HydrationSource == nil then nil else HydrationSource.idPath
end

local function _(List, p1)
	table.insert(List, p1)
end

return function(p1, p2)
	-- upvalues: SignalsModule (copy), t (copy), CreateSignalMapModule (copy), MappingResolverModule (copy), Frozen4 (copy), PreviewKeysModule (copy), config (copy), Frozen1 (copy), TemplateDecodingModule (copy), PreviewEntriesModule (copy), Frozen (copy), PreviewPayloadModule (copy), TemplateInspectorModule (copy), defaultIdPathOf (copy), PreviewDataModule (copy), HubJsonReadsModule (copy), Frozen5 (copy), PreviewTranslationsModule (copy), localizedText (copy), ErrorCollectorModule (copy), Frozen2 (copy), Frozen3 (copy)
	local Template, Template2 = SignalsModule.createSignal("template")
	local Production, Production2 = SignalsModule.createSignal("production")
	local Signal, Signal2 = SignalsModule.createSignal("")
	local Signal1, Signal2_1 = SignalsModule.createSignal("")
	local Signal3, Signal2_2 = SignalsModule.createSignal("")
	local Signal4, Signal2_3 = SignalsModule.createSignal(t)
	local Input, Input2 = SignalsModule.createSignal("input")
	local Signal5, Signal2_4 = SignalsModule.createSignal(nil)
	local Signal6, Signal2_5 = SignalsModule.createSignal(nil)
	local Published, Published2 = SignalsModule.createSignal("published")
	local Signal7, Signal2_6 = SignalsModule.createSignal(nil)
	local Signal8, Signal2_7 = SignalsModule.createSignal(nil)
	local Signal9, Signal2_8 = SignalsModule.createSignal(nil)
	local SignalMapModule = CreateSignalMapModule({})
	local SignalMapModule1 = CreateSignalMapModule({})
	local SignalMapModule2 = CreateSignalMapModule({})
	local Signal10, Signal2_9 = SignalsModule.createSignal(nil)
	local Signal11, Signal2_10 = SignalsModule.createSignal(0)
	local Computed = SignalsModule.createComputed(function(p3)
		-- upvalues: Production (copy), Signal (copy), p1 (copy)
		return p1.templates.data(p3, { environment = Production(p3), ownerId = Signal(p3) }) or {}
	end)
	local Computed1 = SignalsModule.createComputed(function(p3): boolean
		-- upvalues: Template (copy)
		return Template(p3) == "mock"
	end)
	local Computed2 = SignalsModule.createComputed(function(p3)
		-- upvalues: Signal6 (copy), Computed1 (copy), p1 (copy), Production (copy)
		local SignalResult = Signal6(p3)
		local DataResult = if Computed1(p3) and SignalResult ~= nil then p1.mockConfig.data(p3, { environment = Production(p3), id = SignalResult }) else nil
		
		return if DataResult == nil then nil else DataResult.mockApiConfig
	end)
	local Computed3 = SignalsModule.createComputed(function(p3)
		-- upvalues: Published (copy), p1 (copy), Production (copy)
		return if Published(p3) == "published" then p1.mappings.data(p3, { environment = Production(p3) }) else nil
	end)
	local Computed4 = SignalsModule.createComputed(function(p3)
		-- upvalues: Signal7 (copy), Published (copy), p1 (copy), Production (copy)
		local SignalResult = Signal7(p3)
		
		return if Published(p3) == "draft" and SignalResult ~= nil then p1.draftConfig.data(p3, { environment = Production(p3), id = SignalResult }) else nil
	end)
	local Computed5 = SignalsModule.createComputed(function(p3)
		-- upvalues: Computed3 (copy), Computed4 (copy), Published (copy), MappingResolverModule (upval)
		local ComputedResult = Computed3(p3)
		local ComputedResult1 = Computed4(p3)
		
		return if Published(p3) == "published" then if ComputedResult == nil then {} else MappingResolverModule.displayLocationsFromTemplateIdMappings(ComputedResult) elseif ComputedResult1 == nil then {} else MappingResolverModule.displayLocationsFromDraftConfig(ComputedResult1)
	end)
	local Computed6 = SignalsModule.createComputed(function(p3)
		-- upvalues: Computed2 (copy), MappingResolverModule (upval), Computed5 (copy), Signal8 (copy)
		local ComputedResult = Computed2(p3)
		local DisplayLocation = if ComputedResult == nil then nil else ComputedResult.displayLocation
		
		return MappingResolverModule.pickDisplayLocation(Computed5(p3), Signal8(p3) or DisplayLocation)
	end)
	local Computed7 = SignalsModule.createComputed(function(p3)
		-- upvalues: SignalMapModule1 (copy), Production (copy), Frozen4 (upval)
		return SignalMapModule1.get(p3)[Production(p3)] or Frozen4
	end)
	local Computed8 = SignalsModule.createComputed(function(p3)
		-- upvalues: Computed6 (copy), Computed3 (copy), Computed4 (copy), MappingResolverModule (upval), Computed (copy), Computed7 (copy)
		local ComputedResult = Computed6(p3)
		local ComputedResult1 = Computed3(p3)
		local ComputedResult2 = Computed4(p3)
		local t = {}
		local MappingError = nil
		
		if ComputedResult ~= nil then
			if ComputedResult1 == nil then
				if ComputedResult2 ~= nil then
					t, MappingError = MappingResolverModule.fromDraftConfig(ComputedResult2, ComputedResult)
				end
			else
				t, MappingError = MappingResolverModule.fromTemplateIdMappings(ComputedResult1, ComputedResult)
			end
		end
		return {
			rctMap = MappingResolverModule.merge({
				MappingResolverModule.fromIndexEntries(Computed(p3)),
				t,
				Computed7(p3)
			}),
			mappingError = MappingError
		}
	end)
	local Computed9 = SignalsModule.createComputed(function(p3)
		-- upvalues: Computed8 (copy)
		return Computed8(p3).rctMap
	end)
	local Computed10 = SignalsModule.createComputed(function(p3)
		-- upvalues: Template (copy), Signal5 (copy), Signal6 (copy), PreviewKeysModule (upval), Production (copy)
		local TemplateResult = Template(p3)
		
		return PreviewKeysModule.previewScope(TemplateResult, Production(p3), if TemplateResult == "template" then Signal5(p3) else Signal6(p3))
	end)
	local Computed11 = SignalsModule.createComputed(function(p3)
		-- upvalues: SignalMapModule (copy), Computed10 (copy), config (upval)
		return SignalMapModule.get(p3)[Computed10(p3)] or config
	end)
	local Computed12 = SignalsModule.createComputed(function(p3)
		-- upvalues: Production (copy), SignalMapModule2 (copy), Frozen1 (upval), p1 (copy)
		local ProductionResult = Production(p3)
		local HubJsons = {}
		local GetResultEntry = SignalMapModule2.get(p3)[ProductionResult] or Frozen1
		for _, Id in GetResultEntry do
			local DataResult = p1.template.data(p3, { environment = ProductionResult, id = Id })
			
			if DataResult ~= nil then
				HubJsons[Id] = DataResult.hubJson
			end
		end
		return HubJsons
	end)
	local Computed13 = SignalsModule.createComputed(function(p4)
		-- upvalues: Computed12 (copy), TemplateDecodingModule (upval)
		local Schemas = {}
		local Errors = {}
		
		for i, value in Computed12(p4) do
			local Success, Result = pcall(TemplateDecodingModule.decodeUiComponentSchema, value)
			
			if Success then
				Schemas[i] = Result
			else
				Errors[i] = tostring(Result)
			end
		end
		return { schemas = Schemas, errors = Errors }
	end)
	local Computed14 = SignalsModule.createComputed(function(p5)
		-- upvalues: Production (copy), SignalMapModule2 (copy), Frozen1 (upval), p1 (copy)
		local ProductionResult = Production(p5)
		local FailureResults = {}
		local GetResultEntry = SignalMapModule2.get(p5)[ProductionResult] or Frozen1
		for _, Id in GetResultEntry do
			local FailureResult = p1.template.failure(p5, { environment = ProductionResult, id = Id })
			
			if FailureResult ~= nil then
				FailureResults[Id] = FailureResult
			end
		end
		return FailureResults
	end)
	local Computed15 = SignalsModule.createComputed(function(p6)
		-- upvalues: Template (copy), Signal5 (copy), Computed11 (copy)
		if Template(p6) == "template" then
			local SignalResult = Signal5(p6)
			
			return if SignalResult == nil then if Computed11(p6).templateJson == nil then nil else "local-draft" else SignalResult
		else
			return nil
		end
	end)
	local Computed16 = SignalsModule.createComputed(function(p6)
		-- upvalues: Computed11 (copy), Computed15 (copy), TemplateDecodingModule (upval)
		local TemplateJson = Computed11(p6).templateJson
		
		return if Computed15(p6) == nil or TemplateJson == nil then nil else TemplateDecodingModule.decodeEdited(TemplateJson)
	end)
	local Computed17 = SignalsModule.createComputed(function(p6)
		-- upvalues: Computed13 (copy), Computed16 (copy), Computed15 (copy)
		local Schemas = Computed13(p6).schemas
		local ComputedResult = Computed16(p6)
		local ComputedResult1 = Computed15(p6)
		
		if ComputedResult == nil or ComputedResult1 == nil then
			return Schemas
		else
			local Copy = table.clone(Schemas)
			Copy[ComputedResult1] = ComputedResult.schema
			
			return Copy
		end
	end)
	local Computed18 = SignalsModule.createComputed(function(p6)
		-- upvalues: Computed12 (copy), Computed16 (copy), Computed15 (copy)
		local ComputedResult = Computed12(p6)
		local ComputedResult1 = Computed16(p6)
		local ComputedResult2 = Computed15(p6)
		
		if ComputedResult1 == nil or ComputedResult2 == nil then
			return ComputedResult
		else
			local Copy = table.clone(ComputedResult)
			Copy[ComputedResult2] = ComputedResult1.hub
			
			return Copy
		end
	end)
	local Computed19 = SignalsModule.createComputed(function(p6)
		-- upvalues: Computed2 (copy), PreviewEntriesModule (upval)
		local ComputedResult = Computed2(p6)
		
		return PreviewEntriesModule.usable(if ComputedResult == nil then nil else ComputedResult.pageEntries)
	end)
	local Computed20 = SignalsModule.createComputed(function(p6)
		-- upvalues: Template (copy), Frozen (upval), Computed11 (copy), Computed19 (copy)
		return if Template(p6) == "mock" then Computed11(p6).pageEntries or Computed19(p6) else Frozen
	end)
	local Computed21 = SignalsModule.createComputed(function(p6)
		-- upvalues: Computed20 (copy), Computed11 (copy)
		return Computed20(p6)[Computed11(p6).entryIndex]
	end)
	local Computed22 = SignalsModule.createComputed(function(p6)
		-- upvalues: PreviewEntriesModule (upval), Computed21 (copy)
		return PreviewEntriesModule.rctOf(Computed21(p6))
	end)
	local Computed23 = SignalsModule.createComputed(function(p6)
		-- upvalues: Template (copy), Computed15 (copy), Computed22 (copy), MappingResolverModule (upval), Computed9 (copy)
		if Template(p6) == "template" then
			return Computed15(p6)
		else
			local ComputedResult = Computed22(p6)
			
			return if ComputedResult == nil then nil else MappingResolverModule.resolveTemplateId(Computed9(p6), ComputedResult)
		end
	end)
	local Computed24 = SignalsModule.createComputed(function(p6)
		-- upvalues: Template (copy), Computed22 (copy), Computed23 (copy), Computed11 (copy), PreviewPayloadModule (upval), Computed9 (copy)
		if Template(p6) == "mock" then
			return Computed22(p6)
		else
			local ComputedResult = Computed23(p6)
			
			return if ComputedResult == nil then nil else Computed11(p6).rootRct or PreviewPayloadModule.rootRobloxComponent(Computed9(p6), ComputedResult)
		end
	end)
	local Computed25 = SignalsModule.createComputed(function(p6)
		-- upvalues: Computed9 (copy), Computed23 (copy), Computed24 (copy), Template (copy), MappingResolverModule (upval)
		local ComputedResult = Computed9(p6)
		local ComputedResult1 = Computed23(p6)
		local ComputedResult2 = Computed24(p6)
		
		return if Template(p6) == "template" and ComputedResult1 ~= nil and ComputedResult2 ~= nil then MappingResolverModule.pin(ComputedResult, ComputedResult2, ComputedResult1) else ComputedResult
	end)
	local Computed26 = SignalsModule.createComputed(function(p6)
		-- upvalues: Computed23 (copy), Computed18 (copy)
		local ComputedResult = Computed23(p6)
		
		return if ComputedResult == nil then nil else Computed18(p6)[ComputedResult]
	end)
	local Computed27 = SignalsModule.createComputed(function(p6)
		-- upvalues: Computed23 (copy), Computed17 (copy)
		local ComputedResult = Computed23(p6)
		
		return if ComputedResult == nil then nil else Computed17(p6)[ComputedResult]
	end)
	local Computed28 = SignalsModule.createComputed(function(p6)
		-- upvalues: Computed26 (copy), Computed27 (copy), TemplateInspectorModule (upval), defaultIdPathOf (upval), PreviewDataModule (upval)
		local ComputedResult = Computed26(p6)
		local ComputedResult1 = Computed27(p6)
		local T = if ComputedResult == nil then {} else TemplateInspectorModule.hydrationSpecsFromSchema(ComputedResult, defaultIdPathOf)
		local T1 = if ComputedResult1 == nil then {} else PreviewDataModule.neededInputPaths(TemplateInspectorModule.inspect(ComputedResult1).bindingPaths, T)
		
		return {
			specs = T,
			paths = T1,
			defaultInput = PreviewDataModule.defaultInputFor(T1)
		}
	end)
	local Computed29 = SignalsModule.createComputed(function(p6)
		-- upvalues: Template (copy), HubJsonReadsModule (upval), Computed21 (copy), Computed11 (copy), Computed28 (copy)
		if Template(p6) == "mock" then
			return HubJsonReadsModule.field(Computed21(p6), "inputData")
		else
			local ComputedResult = Computed11(p6)
			
			return ComputedResult.inputs[ComputedResult.entryIndex] or Computed28(p6).defaultInput
		end
	end)
	local Computed30 = SignalsModule.createComputed(function(p6)
		-- upvalues: Computed2 (copy), Template (copy), Computed11 (copy), Frozen5 (upval)
		local ComputedResult = Computed2(p6)
		local HydrationData = if Template(p6) == "mock" and ComputedResult ~= nil then ComputedResult.hydrationData else nil
		
		return Computed11(p6).hydration or (HydrationData or Frozen5)
	end)
	local Computed31 = SignalsModule.createComputed(function(p6)
		-- upvalues: Template (copy), Computed24 (copy), PreviewEntriesModule (upval), Computed29 (copy), Frozen (upval), Computed20 (copy), Computed11 (copy)
		if Template(p6) == "template" then
			local ComputedResult = Computed24(p6)
			
			return if ComputedResult == nil then Frozen else {
				PreviewEntriesModule.templateEntry(ComputedResult, Computed29(p6))
			}
		else
			return PreviewEntriesModule.withIdentifier(Computed20(p6), Computed11(p6).entryIndex)
		end
	end)
	local Computed32 = SignalsModule.createComputed(function(p6)
		-- upvalues: PreviewPayloadModule (upval), Computed17 (copy), Computed25 (copy), Computed31 (copy), Computed23 (copy)
		local TemplateIds = PreviewPayloadModule.reachable({
			schemas = Computed17(p6),
			rctMap = Computed25(p6),
			pageEntries = Computed31(p6)
		}).templateIds
		local ComputedResult = Computed23(p6)
		
		if ComputedResult ~= nil and not table.find(TemplateIds, ComputedResult) then
			table.insert(TemplateIds, 1, ComputedResult)
		end
		return TemplateIds
	end)
	local Computed33 = SignalsModule.createComputed(function(p6)
		-- upvalues: Computed14 (copy), Computed13 (copy), Computed15 (copy), Computed16 (copy)
		local t = {}
		
		for i in Computed14(p6) do
			t[i] = true
		end
		for _error in Computed13(p6).errors do
			t[_error] = true
		end
		local ComputedResult = Computed15(p6)
		
		if Computed16(p6) ~= nil and ComputedResult ~= nil then
			t[ComputedResult] = true
		end
		return t
	end)
	local Computed34 = SignalsModule.createComputed(function(p7)
		-- upvalues: Computed17 (copy), Computed27 (copy), Computed24 (copy), PreviewPayloadModule (upval), Computed25 (copy), Computed31 (copy), Computed30 (copy), PreviewTranslationsModule (upval), localizedText (upval)
		local ComputedResult = Computed17(p7)
		
		return if Computed27(p7) == nil or Computed24(p7) == nil then nil else PreviewPayloadModule.assemble({
			schemas = ComputedResult,
			rctMap = Computed25(p7),
			pageEntries = Computed31(p7),
			hydrationData = Computed30(p7),
			localizedLiterals = PreviewTranslationsModule.build(ComputedResult, localizedText)
		})
	end)
	local Computed35 = SignalsModule.createComputed(function(p7)
		-- upvalues: Computed34 (copy), Computed22 (copy), Computed23 (copy)
		local ComputedResult = Computed34(p7)
		local T = if ComputedResult == nil then {} else table.clone(ComputedResult.unresolvedRcts)
		local ComputedResult1 = Computed22(p7)
		
		if ComputedResult1 ~= nil and Computed23(p7) == nil and not table.find(T, ComputedResult1) then
			table.insert(T, ComputedResult1)
		end
		return T
	end)
	local Computed36 = SignalsModule.createComputed(function(p7)
		-- upvalues: Computed35 (copy), Computed7 (copy)
		local Copy = table.clone(Computed35(p7))
		
		for i in Computed7(p7) do
			if not table.find(Copy, i) then
				table.insert(Copy, i)
			end
		end
		table.sort(Copy)
		
		return Copy
	end)
	local Computed37 = SignalsModule.createComputed(function(p8): boolean
		-- upvalues: Production (copy), Signal (copy), p1 (copy)
		local config = { environment = Production(p8), ownerId = Signal(p8) }
		local FailureResult = p1.templates.failure(p8, config)
		
		return p1.templates.status(p8, config) == "NotReady" and FailureResult == nil
	end)
	local Computed38 = SignalsModule.createComputed(function(p8): boolean
		-- upvalues: Production (copy), Signal1 (copy), Template (copy), p1 (copy)
		local config = { environment = Production(p8), ownerId = Signal1(p8) }
		local v1 = false
		
		if Template(p8) == "mock" then
			local FailureResult = p1.mockConfigs.failure(p8, config)
			v1 = p1.mockConfigs.status(p8, config) == "NotReady" and FailureResult == nil
		end
		return v1
	end)
	local Computed39 = SignalsModule.createComputed(function(p8): boolean
		-- upvalues: Signal6 (copy), Template (copy), Production (copy), p1 (copy)
		local SignalResult = Signal6(p8)
		
		if Template(p8) == "mock" and SignalResult ~= nil then
			local config = { environment = Production(p8), id = SignalResult }
			local FailureResult = p1.mockConfig.failure(p8, config)
			
			return p1.mockConfig.status(p8, config) == "NotReady" and FailureResult == nil
		else
			return false
		end
	end)
	local Computed40 = SignalsModule.createComputed(function(p8): boolean
		-- upvalues: Production (copy), Published (copy), p1 (copy), Signal3 (copy), Signal7 (copy)
		local ProductionResult = Production(p8)
		
		if Published(p8) == "published" then
			local config = { environment = ProductionResult }
			local FailureResult = p1.mappings.failure(p8, config)
			
			return p1.mappings.status(p8, config) == "NotReady" and FailureResult == nil
		end
		local config = { environment = ProductionResult, ownerId = Signal3(p8) }
		local FailureResult = p1.draftConfigs.failure(p8, config)
		
		if p1.draftConfigs.status(p8, config) == "NotReady" and FailureResult == nil then
			return true
		end
		local SignalResult = Signal7(p8)
		
		if SignalResult == nil then
			return false
		else
			local config1 = { environment = ProductionResult, id = SignalResult }
			local FailureResult1 = p1.draftConfig.failure(p8, config1)
			
			return p1.draftConfig.status(p8, config1) == "NotReady" and FailureResult1 == nil
		end
	end)
	local Computed41 = SignalsModule.createComputed(function(p8): boolean
		-- upvalues: Computed17 (copy), Computed16 (copy), Computed15 (copy), Computed14 (copy), Computed13 (copy), Computed32 (copy)
		local ComputedResult = Computed17(p8)
		local ComputedResult1 = Computed16(p8)
		local ComputedResult2 = Computed15(p8)
		local ComputedResult3 = Computed14(p8)
		local Errors = Computed13(p8).errors
		
		for _, value in Computed32(p8) do
			if (ComputedResult1 == nil or value ~= ComputedResult2) and ComputedResult[value] == nil and ComputedResult3[value] == nil and Errors[value] == nil then
				return true
			end
		end
		return false
	end)
	local GetEntriesFunction = p2.getEntries
	
	local function _(Id, Text)
		return { id = Id, text = Text }
	end
	
	return {
		getMode = Template,
		setMode = Template2,
		getEnvironment = Production,
		setEnvironment = Production2,
		getTemplateOwnerId = Signal,
		setTemplateOwnerId = Signal2,
		getMockOwnerId = Signal1,
		setMockOwnerId = Signal2_1,
		getDraftOwnerId = Signal3,
		setDraftOwnerId = Signal2_2,
		getCanvasSize = Signal4,
		setCanvasSize = Signal2_3,
		getPane = Input,
		setPane = Input2,
		getSelectedTemplateId = Signal5,
		setSelectedTemplateId = Signal2_4,
		getSelectedMockId = Signal6,
		setSelectedMockId = Signal2_5,
		getMappingSource = Published,
		setMappingSource = Published2,
		getSelectedDraftName = Signal7,
		setSelectedDraftName = Signal2_6,
		getSelectedDisplayLocation = Signal8,
		setSelectedDisplayLocation = Signal2_7,
		editsByScope = SignalMapModule,
		overridesByEnvironment = SignalMapModule1,
		requestedIds = SignalMapModule2,
		getSeedInputs = Signal10,
		setSeedInputs = Signal2_9,
		getSeedCount = Signal11,
		setSeedCount = Signal2_10,
		templateIndex = Computed,
		mockConfigs = SignalsModule.createComputed(function(p9)
			-- upvalues: Production (copy), Signal1 (copy), p1 (copy)
			return p1.mockConfigs.data(p9, { environment = Production(p9), ownerId = Signal1(p9) }) or {}
		end),
		draftConfigs = SignalsModule.createComputed(function(p9)
			-- upvalues: Production (copy), Signal3 (copy), p1 (copy)
			return p1.draftConfigs.data(p9, { environment = Production(p9), ownerId = Signal3(p9) }) or {}
		end),
		isMockMode = Computed1,
		mockConfig = Computed2,
		publishedMappings = Computed3,
		draftBody = Computed4,
		displayLocations = Computed5,
		displayLocationChoices = SignalsModule.createComputed(function(p9)
			-- upvalues: Computed5 (copy)
			local List = {}
			
			for _, Id in Computed5(p9) do
				table.insert(List, { id = Id, text = Id })
			end
			return List
		end),
		displayLocation = Computed6,
		overrides = Computed7,
		mapped = Computed8,
		rctMap = Computed9,
		editsKey = Computed10,
		edits = Computed11,
		patchEdits = function(Callback: (any) -> ())
			-- upvalues: Computed10 (copy), SignalMapModule (copy), config (upval)
			local ComputedResult = Computed10(false)
			local Copy = table.clone(SignalMapModule.get(false)[ComputedResult] or config)
			Callback(Copy)
			SignalMapModule.set(ComputedResult, Copy)
		end,
		hubById = Computed12,
		decoded = Computed13,
		fetchErrors = Computed14,
		templateRootId = Computed15,
		editedTemplate = Computed16,
		schemas = Computed17,
		allHubs = Computed18,
		templateJson = SignalsModule.createComputed(function(p10)
			-- upvalues: Template (copy), Signal5 (copy), Computed11 (copy), Computed12 (copy)
			if Template(p10) ~= "template" then
				return nil
			end
			local SignalResult = Signal5(p10)
			local TemplateJson = Computed11(p10).templateJson
			
			if not TemplateJson then
				if SignalResult ~= nil then
					return Computed12(p10)[SignalResult]
				end
				TemplateJson = nil
			end
			return TemplateJson
		end),
		mockEntries = Computed19,
		editedPageEntries = Computed20,
		selectedEntry = Computed21,
		selectedEntryRct = Computed22,
		rootTemplateId = Computed23,
		rootRct = Computed24,
		rootHub = Computed26,
		rootSchema = Computed27,
		rootReads = Computed28,
		inputData = Computed29,
		hydrationData = Computed30,
		pageEntries = Computed31,
		identifier = SignalsModule.createComputed(function(p10)
			-- upvalues: PreviewEntriesModule (upval), Computed21 (copy)
			return PreviewEntriesModule.identifierOf(Computed21(p10))
		end),
		inScope = Computed32,
		failedIds = Computed33,
		fetchTargets = SignalsModule.createComputed(function(p10)
			-- upvalues: Computed33 (copy), PreviewPayloadModule (upval), Computed17 (copy), Computed25 (copy), Computed31 (copy), Computed23 (copy), Computed18 (copy)
			local ComputedResult = Computed33(p10)
			local NextFetchTargetsResult = PreviewPayloadModule.nextFetchTargets({
				schemas = Computed17(p10),
				failedIds = ComputedResult,
				rctMap = Computed25(p10),
				pageEntries = Computed31(p10)
			})
			local ComputedResult1 = Computed23(p10)
			
			if ComputedResult1 ~= nil and Computed18(p10)[ComputedResult1] == nil and Computed17(p10)[ComputedResult1] == nil and not ComputedResult[ComputedResult1] then
				table.insert(NextFetchTargetsResult, 1, ComputedResult1)
			end
			return NextFetchTargetsResult
		end),
		assembled = Computed34,
		unresolvedRcts = Computed35,
		pickableRcts = Computed36,
		activeRct = SignalsModule.createComputed(function(p10)
			-- upvalues: Computed36 (copy), Signal9 (copy)
			local ComputedResult = Computed36(p10)
			local SignalResult = Signal9(p10)
			
			return if SignalResult == nil or table.find(ComputedResult, SignalResult) == nil then ComputedResult[1] else SignalResult
		end),
		setPickedRct = Signal2_8,
		storyErrors = SignalsModule.createComputed(function(p10)
			-- upvalues: Production (copy), Computed16 (copy), Computed15 (copy), ErrorCollectorModule (upval), p1 (copy), Signal (copy), Template (copy), Signal1 (copy), Signal6 (copy), Published (copy), Signal3 (copy), Signal7 (copy), Computed8 (copy), Computed14 (copy), Computed13 (copy), Computed32 (copy), Computed35 (copy), Computed34 (copy)
			local List = {}
			local ProductionResult = Production(p10)
			local ComputedResult = Computed16(p10)
			local ComputedResult1 = Computed15(p10)
			
			local function _(p11)
				-- upvalues: List (copy), ErrorCollectorModule (upval)
				if p11 ~= nil then
					table.insert(List, ErrorCollectorModule.storyError("SourceFetchFailed", p11))
				end
			end
			
			local FailureResult = p1.templates.failure(p10, { environment = ProductionResult, ownerId = Signal(p10) })
			
			if FailureResult ~= nil then
				table.insert(List, ErrorCollectorModule.storyError("SourceFetchFailed", FailureResult))
			end
			if Template(p10) == "mock" then
				local FailureResult1 = p1.mockConfigs.failure(p10, { environment = ProductionResult, ownerId = Signal1(p10) })
				
				if FailureResult1 ~= nil then
					table.insert(List, ErrorCollectorModule.storyError("SourceFetchFailed", FailureResult1))
				end
				local SignalResult = Signal6(p10)
				
				if SignalResult ~= nil then
					local FailureResult2 = p1.mockConfig.failure(p10, { environment = ProductionResult, id = SignalResult })
					
					if FailureResult2 ~= nil then
						table.insert(List, ErrorCollectorModule.storyError("SourceFetchFailed", FailureResult2))
					end
				end
			end
			if Published(p10) == "published" then
				local FailureResult3 = p1.mappings.failure(p10, { environment = ProductionResult })
				
				if FailureResult3 ~= nil then
					table.insert(List, ErrorCollectorModule.storyError("SourceFetchFailed", FailureResult3))
				end
			else
				local FailureResult1 = p1.draftConfigs.failure(p10, { environment = ProductionResult, ownerId = Signal3(p10) })
				
				if FailureResult1 ~= nil then
					table.insert(List, ErrorCollectorModule.storyError("SourceFetchFailed", FailureResult1))
				end
				local SignalResult = Signal7(p10)
				
				if SignalResult ~= nil then
					local FailureResult4 = p1.draftConfig.failure(p10, { environment = ProductionResult, id = SignalResult })
					
					if FailureResult4 ~= nil then
						table.insert(List, ErrorCollectorModule.storyError("SourceFetchFailed", FailureResult4))
					end
				end
			end
			local MappingError = Computed8(p10).mappingError
			
			if MappingError ~= nil then
				table.insert(List, ErrorCollectorModule.storyError("MappingUnavailable", MappingError))
			end
			local ComputedResult3 = Computed14(p10)
			local Errors = Computed13(p10).errors
			
			for _, value in Computed32(p10) do
				if ComputedResult == nil or value ~= ComputedResult1 then
					if ComputedResult3[value] ~= nil then
						table.insert(List, ErrorCollectorModule.storyError("TemplateFetchFailed", `{value}: {ComputedResult3[value]}`))
					end
					if Errors[value] ~= nil then
						table.insert(List, ErrorCollectorModule.storyError("TemplateDecodeFailed", `{value}: {Errors[value]}`))
					end
				end
			end
			if ComputedResult ~= nil and ComputedResult.error ~= nil then
				table.insert(List, ErrorCollectorModule.storyError("TemplateDecodeFailed", `{ComputedResult1}: {ComputedResult.error}`))
			end
			for _, value1 in Computed35(p10) do
				table.insert(List, ErrorCollectorModule.storyError("UnresolvedRct", `{value1}: pick a template for it in Mappings`))
			end
			local ComputedResult2 = Computed34(p10)
			
			if ComputedResult2 ~= nil and ComputedResult2.error ~= nil then
				table.insert(List, ErrorCollectorModule.storyError("AssembleFailed", ComputedResult2.error))
			end
			return List
		end),
		rctChoices = SignalsModule.createComputed(function(p11)
			-- upvalues: Template (copy), Frozen2 (upval), Computed23 (copy), Computed (copy)
			if Template(p11) ~= "template" then
				return Frozen2
			end
			local ComputedResult = Computed23(p11)
			local List = {}
			
			for _, value in Computed(p11) do
				if value.templateId == ComputedResult and #value.robloxComponents > 1 then
					for _, robloxComponent in value.robloxComponents do
						table.insert(List, { id = robloxComponent, text = robloxComponent })
					end
				end
			end
			return List
		end),
		entryChoices = SignalsModule.createComputed(function(p12)
			-- upvalues: Computed20 (copy), PreviewEntriesModule (upval)
			local List = {}
			
			for i, value in Computed20(p12) do
				table.insert(List, {
					id = tostring(i),
					text = PreviewEntriesModule.labelOf(value, i)
				})
			end
			return List
		end),
		pane = SignalsModule.createComputed(function(p13)
			-- upvalues: Template (copy), Input (copy)
			local TemplateResult = Template(p13)
			local InputResult = Input(p13)
			
			return if TemplateResult == "mock" and (InputResult == "template" or InputResult == "input") then "entries" elseif TemplateResult == "template" and InputResult == "entries" then "template" else InputResult
		end),
		isPending = function(p13, p14): boolean
			return p13 == "NotReady" and p14 == nil
		end,
		templatesLoading = Computed37,
		mockConfigsLoading = Computed38,
		mockConfigLoading = Computed39,
		mappingsLoading = Computed40,
		templatesPending = Computed41,
		loading = SignalsModule.createComputed(function(p13)
			-- upvalues: Computed37 (copy), Computed38 (copy), Computed39 (copy), Computed40 (copy), Computed41 (copy)
			return Computed37(p13) or (Computed38(p13) or (Computed39(p13) or (Computed40(p13) or Computed41(p13))))
		end),
		errors = GetEntriesFunction,
		paneTabs = SignalsModule.createComputed(function(p13)
			-- upvalues: Template (copy), GetEntriesFunction (copy)
			local List = {}
			
			if Template(p13) == "template" then
				table.insert(List, { id = "template", text = "Template" })
				table.insert(List, { id = "input", text = "Input" })
			else
				table.insert(List, { id = "entries", text = "Page entries" })
			end
			table.insert(List, { id = "hydration", text = "Hydration" })
			table.insert(List, { id = "mappings", text = "Mappings" })
			table.insert(List, {
				id = "errors",
				text = `Errors ({#GetEntriesFunction(p13)})`
			})
			
			return List
		end),
		statusText = SignalsModule.createComputed(function(p13): string
			-- upvalues: Computed23 (copy), Computed21 (copy), Computed22 (copy), Computed37 (copy), Computed38 (copy), Computed27 (copy), Computed16 (copy), Computed33 (copy), Computed11 (copy), Signal10 (copy), Computed24 (copy), GetEntriesFunction (copy), Template (copy)
			local ComputedResult = Computed23(p13)
			local ComputedResult1 = Computed21(p13)
			local ComputedResult2 = Computed22(p13)
			
			return if Computed37(p13) then "Loading templates…" elseif Computed38(p13) then "Loading mock API configs…" elseif ComputedResult == nil or Computed27(p13) ~= nil or Computed16(p13) ~= nil or Computed33(p13)[ComputedResult] ~= nil then if ComputedResult1 == nil or ComputedResult2 ~= nil then if ComputedResult1 == nil or ComputedResult ~= nil then if Signal10(p13) == nil then if ComputedResult == nil then if Template(p13) == "template" then "Pick a template, or write one in the Template pane." else "Pick a mock API config, or write page entries in the Page entries pane." else "Not rendered; see Errors" else `Rendering {ComputedResult} as {Computed24(p13)}  •  {#GetEntriesFunction(p13)} error(s)` else `No template mapped for RCT '{ComputedResult2}'` else `Page entry {Computed11(p13).entryIndex} has no pageEntry.robloxComponent` else `Loading {ComputedResult}…`
		end),
		neededInputPaths = SignalsModule.createComputed(function(p14)
			-- upvalues: Computed28 (copy)
			return Computed28(p14).paths
		end),
		hydrationReads = SignalsModule.createComputed(function(p14)
			-- upvalues: Computed23 (copy), PreviewDataModule (upval), Computed30 (copy), Computed29 (copy), Computed28 (copy), PreviewEntriesModule (upval), Computed18 (copy), Computed32 (copy), defaultIdPathOf (upval)
			local ComputedResult = Computed23(p14)
			
			return PreviewDataModule.hydrationReads({
				hydrationData = Computed30(p14),
				inputData = Computed29(p14),
				root = if ComputedResult == nil then nil else {
					templateId = ComputedResult,
					specs = Computed28(p14).specs
				},
				others = PreviewEntriesModule.otherTemplateSpecs(Computed18(p14), Computed32(p14), ComputedResult, defaultIdPathOf)
			})
		end),
		inputRows = SignalsModule.createComputed(function(p14)
			-- upvalues: Computed29 (copy), Computed28 (copy), PreviewDataModule (upval), Frozen3 (upval)
			local List = {}
			local ComputedResult = Computed29(p14)
			
			for _, path in Computed28(p14).paths do
				local PathStatusResult = PreviewDataModule.pathStatus(ComputedResult, path)
				table.insert(List, {
					key = path,
					text = `{path}: {PathStatusResult}`,
					isOk = PathStatusResult == "set"
				})
			end
			return if #List == 0 then Frozen3 else List
		end),
		templateRows = SignalsModule.createComputed(function(p15)
			-- upvalues: Computed16 (copy), Computed23 (copy), Computed24 (copy), Computed11 (copy), Signal5 (copy), Frozen3 (upval)
			local List = {}
			local ComputedResult = Computed16(p15)
			local ComputedResult1 = Computed23(p15)
			local ComputedResult2 = Computed24(p15)
			
			if ComputedResult == nil or ComputedResult.error == nil then
				if ComputedResult1 ~= nil and ComputedResult2 ~= nil then
					table.insert(List, {
						key = "root",
						isOk = true,
						text = `{ComputedResult1} renders as {ComputedResult2}`
					})
				end
			else
				table.insert(List, {
					key = "decode",
					text = "Doesn't decode as a UiComponentSchema",
					isOk = false,
					detail = ComputedResult.error
				})
			end
			if Computed11(p15).templateJson ~= nil then
				local SignalResult = Signal5(p15)
				table.insert(List, {
					key = "edited",
					isOk = true,
					text = if SignalResult == nil then "Local draft" else `Edited locally from {SignalResult}`
				})
			end
			return if #List == 0 then Frozen3 else List
		end),
		entryRows = SignalsModule.createComputed(function(p15)
			-- upvalues: Computed11 (copy), Computed9 (copy), Computed20 (copy), PreviewEntriesModule (upval), MappingResolverModule (upval), Computed28 (copy), PreviewDataModule (upval), HubJsonReadsModule (upval), Signal6 (copy), Frozen3 (upval)
			local List = {}
			local ComputedResult = Computed11(p15)
			local ComputedResult1 = Computed9(p15)
			
			for i, value in Computed20(p15) do
				local RctOfResult = PreviewEntriesModule.rctOf(value)
				local ResolveTemplateIdResult = if RctOfResult == nil then nil else MappingResolverModule.resolveTemplateId(ComputedResult1, RctOfResult)
				local List1 = {}
				
				if i == ComputedResult.entryIndex then
					for _, path in Computed28(p15).paths do
						if PreviewDataModule.pathStatus(HubJsonReadsModule.field(value, "inputData"), path) ~= "set" then
							table.insert(List1, path)
						end
					end
				end
				table.insert(List, {
					key = tostring(i),
					text = `{PreviewEntriesModule.labelOf(value, i)}: {ResolveTemplateIdResult or "no template"}`,
					detail = if #List1 > 0 then `inputData doesn't set {table.concat(List1, ", ")}` else nil,
					isOk = ResolveTemplateIdResult ~= nil and #List1 == 0
				})
			end
			if ComputedResult.pageEntries ~= nil then
				table.insert(List, {
					key = "edited",
					isOk = true,
					text = if Signal6(p15) == nil then "Local page entries" else "Edited locally from the mock config"
				})
			end
			return if #List == 0 then Frozen3 else List
		end)
	}
end