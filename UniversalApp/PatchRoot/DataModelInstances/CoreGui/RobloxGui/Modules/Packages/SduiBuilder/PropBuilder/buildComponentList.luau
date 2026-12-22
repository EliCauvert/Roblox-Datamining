local SduiBuilder = script:FindFirstAncestor("SduiBuilder")
local Parent = SduiBuilder.Parent
local SignalsModule = require(Parent.Signals)
local TypedTutilsModule = require(Parent.TypedTutils.TypedTutils)
local SduiPropUtilitiesModule = require(SduiBuilder.PropBuilder.SduiPropUtilities)
local SduiLoggerModule = require(SduiBuilder.SduiLogger)
local SduiErrorsModule = require(SduiBuilder.SduiErrors)
local AddSduiErrorContextFieldsModule = require(SduiBuilder.addSduiErrorContextFields)
local SduiParseHelpersModule = require(SduiBuilder.SduiParseHelpers)
local SduiListEntryNormalizerModule = require(SduiBuilder.PropBuilder.SduiListEntryNormalizer)
local SduiListEntrySorterModule = require(SduiBuilder.PropBuilder.SduiListEntrySorter)
local SduiListEntryRendererModule = require(SduiBuilder.PropBuilder.SduiListEntryRenderer)
local SduiPoolEntryHelpersModule = require(SduiBuilder.PropBuilder.SduiPoolEntryHelpers)
local CompileComponentListModule = require(SduiBuilder.PropBuilder.compileComponentList)
local PropResultCategory = require(SduiBuilder.SduiClientBindingTypes).PropResultCategory

local function _(List, p1): boolean
	if p1 ~= nil then
		return true
	end
	for _, value in List do
		if value.sortRankProp ~= nil then
			return true
		end
	end
	return false
end

local function buildItemsFromEntries(NormalizeBoundDataResult, OrderedIdentifiers, CreateComputed, Tbl, p2, p3, p4, CaptureErrorContextResult, p5, p6, DeferItemBuild, Callback1, PoolEntryConfigs, Callback)
	-- upvalues: SduiListEntrySorterModule (copy), SduiPoolEntryHelpersModule (copy), SduiListEntryRendererModule (copy)
	local Flag = nil
	if OrderedIdentifiers == nil then
		Flag = false
		
		for _, value in NormalizeBoundDataResult do
			if value.sortRankProp ~= nil then
				Flag = true
				break
			end
		end
	else
		Flag = true
	end
	if CreateComputed ~= nil and Flag then
		CreateComputed = nil
	end
	if CreateComputed ~= nil then
		for i in CreateComputed do
			local NormalizeBoundDataResultEntry = NormalizeBoundDataResult[i]
			
			if NormalizeBoundDataResultEntry == nil or Tbl == nil or Tbl[i] ~= NormalizeBoundDataResultEntry.item then
				CreateComputed[i] = nil
			end
		end
	end
	local ApplyOrderResult = SduiListEntrySorterModule.applyOrder(NormalizeBoundDataResult, OrderedIdentifiers, p6, p3, p2, p4, p5)
	local InputSlicer = nil
	local EntryConfigExtrasFunction = nil
	local PoolSections = SduiPoolEntryHelpersModule.computePoolSections(ApplyOrderResult, PoolEntryConfigs)
	local HasCallback = Callback1 ~= nil or SduiPoolEntryHelpersModule.sectionsHaveMultiRow(PoolSections)
	local CallbackResult = if Flag and not HasCallback and Callback ~= nil then Callback() else nil
	local T = if CallbackResult == nil then nil else {}
	
	if CallbackResult ~= nil and T ~= nil then
		for _, value1 in ApplyOrderResult do
			local Identifier = value1.identifier
			
			if Identifier ~= nil then
				T[Identifier] = (T[Identifier] or 0) + 1
			end
		end
		local t = {}
		
		for i1, value2 in ApplyOrderResult do
			local Identifier = value2.identifier
			local CallbackResultEntry = if Identifier == nil or T[Identifier] ~= 1 then nil else CallbackResult[Identifier]
			
			if CallbackResultEntry ~= nil and CallbackResultEntry.item == value2.item and CallbackResultEntry.template == value2.template and CallbackResultEntry.isInline == value2.isInline then
				t[i1] = CallbackResultEntry.config
			end
		end
		CreateComputed = t
	end
	if HasCallback then
		local PoolEntryFns = SduiPoolEntryHelpersModule.createPoolEntryFns(PoolSections, p2, p3, p4, CaptureErrorContextResult, if Callback1 == nil then nil else Callback1(p6))
		InputSlicer = PoolEntryFns.inputSlicer
		EntryConfigExtrasFunction = PoolEntryFns.entryConfigExtrasFunction
	end
	if InputSlicer == nil then
		InputSlicer = SduiListEntryRendererModule.createInputSlicer(p2, p3, p4, CaptureErrorContextResult)
	end
	local EntryConfigs, EntryConfigs2 = SduiListEntryRendererModule.buildEntryConfigs(ApplyOrderResult, InputSlicer, CreateComputed, p4, CaptureErrorContextResult, p5, p3, p6, DeferItemBuild, EntryConfigExtrasFunction)
	
	if Tbl ~= nil then
		table.clear(Tbl)
		
		for _, value3 in EntryConfigs2 do
			Tbl[value3] = ApplyOrderResult[value3].item
		end
	end
	if CallbackResult ~= nil and T ~= nil then
		table.clear(CallbackResult)
		
		for i2, value4 in EntryConfigs2 do
			local ApplyOrderResultEntry = ApplyOrderResult[value4]
			local Identifier = ApplyOrderResultEntry.identifier
			
			if Identifier ~= nil and T[Identifier] == 1 then
				CallbackResult[Identifier] = {
					item = ApplyOrderResultEntry.item,
					template = ApplyOrderResultEntry.template,
					isInline = ApplyOrderResultEntry.isInline,
					config = EntryConfigs[i2]
				}
			end
		end
	end
	return EntryConfigs, EntryConfigs2
end

return function(_, p7, p8, Callback1, p9, p10, p11)
	-- upvalues: CompileComponentListModule (copy), AddSduiErrorContextFieldsModule (copy), SduiLoggerModule (copy), SduiErrorsModule (copy), PropResultCategory (copy), SduiPoolEntryHelpersModule (copy), SduiPropUtilitiesModule (copy), SduiListEntryNormalizerModule (copy), buildItemsFromEntries (copy), SignalsModule (copy), TypedTutilsModule (copy), SduiParseHelpersModule (copy)
	local P18 = p11 or CompileComponentListModule.compile(if type(p7) == "table" then p7 else nil, nil, nil)
	local DefaultItem = if p7 then p7.default_item else nil
	local OrderedIdentifiers = if p7 then p7.ordered_identifiers else nil
	local ItemOverrides = if p7 then p7.item_overrides else nil
	local DeferItemBuild = if p7 then p7.defer_item_build else nil
	local SourceType = P18.sourceType
	
	if SourceType == nil then
		local config = {
			message = "ComponentList missing source",
			name = p9.debugName,
			componentType = p9.currentComponentType,
			parserName = p9.currentParserName
		}
		AddSduiErrorContextFieldsModule(config, p9.errorContext)
		SduiLoggerModule.reportError(SduiErrorsModule.SduiErrorType.FailedToParseProp, config, p9.appPage)
		
		return function()
			return { data = {} }
		end, PropResultCategory.PropSignal
	end
	local CaptureErrorContextResult = CompileComponentListModule.captureErrorContext(p9, p11)
	local ResolvePoolDataGetterResult = SduiPoolEntryHelpersModule.resolvePoolDataGetter(P18.poolPath, p8, p9, Callback1, P18.poolPathSegments)
	local PoolEntryConfigs = P18.poolEntryConfigs
	
	if SourceType == "binding_path" then
		local CreateComputed = nil
		local t = {}
		local T = nil
		
		local function getBuiltByIdentifier()
			-- upvalues: T (ref)
			if T == nil then
				T = {}
			end
			return T
		end
		
		return SignalsModule.createComputed(SduiPropUtilitiesModule.generateDynamicBindingPropValue(P18.bindingPath, p8, p9, Callback1, function(p12, p13)
			-- upvalues: SduiListEntryNormalizerModule (upval), DefaultItem (copy), ItemOverrides (copy), p9 (copy), P18 (copy), buildItemsFromEntries (upval), OrderedIdentifiers (copy), CreateComputed (ref), t (copy), Callback1 (copy), p8 (copy), CaptureErrorContextResult (copy), p10 (copy), DeferItemBuild (copy), ResolvePoolDataGetterResult (copy), PoolEntryConfigs (copy), getBuiltByIdentifier (copy)
			local ItemsFromEntries, ItemsFromEntries2 = buildItemsFromEntries(SduiListEntryNormalizerModule.normalizeBoundData(p12, DefaultItem, ItemOverrides, p9, P18), OrderedIdentifiers, CreateComputed, t, Callback1, p8, p9, CaptureErrorContextResult, p10, p13, DeferItemBuild, ResolvePoolDataGetterResult, PoolEntryConfigs, getBuiltByIdentifier)
			local t1 = {}
			
			for i, value in ItemsFromEntries2 do
				t1[value] = ItemsFromEntries[i]
			end
			CreateComputed = t1
			
			return ItemsFromEntries
		end, nil, P18.bindingPathSegments), TypedTutilsModule.shallowEqual), PropResultCategory.PropSignal
	elseif SourceType == "literal" then
		local CreateComputed = if p7 then p7.source else nil
		local Value = if CreateComputed then CreateComputed.value else nil
		CreateComputed = if Value then Value.items else nil
		
		if CreateComputed == nil then
			local function T()
				return { data = {} }
			end
			
			return T, PropResultCategory.PropSignal
		else
			local function T(p14)
				-- upvalues: SduiListEntryNormalizerModule (upval), CreateComputed (copy), DefaultItem (copy), p9 (copy), P18 (copy), buildItemsFromEntries (upval), OrderedIdentifiers (copy), Callback1 (copy), p8 (copy), CaptureErrorContextResult (copy), p10 (copy), DeferItemBuild (copy), ResolvePoolDataGetterResult (copy), PoolEntryConfigs (copy), CompileComponentListModule (upval), SduiParseHelpersModule (upval)
				local Success, Result = pcall(function()
					-- upvalues: SduiListEntryNormalizerModule (upval), CreateComputed (upval), DefaultItem (upval), p9 (upval), P18 (upval), buildItemsFromEntries (upval), OrderedIdentifiers (upval), Callback1 (upval), p8 (upval), CaptureErrorContextResult (upval), p10 (upval), p14 (copy), DeferItemBuild (upval), ResolvePoolDataGetterResult (upval), PoolEntryConfigs (upval)
					return (buildItemsFromEntries(SduiListEntryNormalizerModule.normalizeLiteralItems(CreateComputed, DefaultItem, p9, P18), OrderedIdentifiers, nil, nil, Callback1, p8, p9, CaptureErrorContextResult, p10, p14, DeferItemBuild, ResolvePoolDataGetterResult, PoolEntryConfigs))
				end)
				
				if Success then
					return { data = Result }
				else
					CompileComponentListModule.report(CaptureErrorContextResult, p9, `Failed to build ComponentList from literal source: {SduiParseHelpersModule.stringifyValue(Result)}`)
					
					return { data = {} }
				end
			end
			
			return T, PropResultCategory.PropSignal
		end
	elseif SourceType ~= "pool" then
		local CreateComputed: (any) -> () = error
		CreateComputed(`Unknown ComponentList source kind: {SourceType}`)
		
		return
	else
		local CreateComputed = SignalsModule
		CreateComputed = CreateComputed.createComputed
		CreateComputed = CreateComputed(function(p14)
			-- upvalues: Callback1 (copy), SduiListEntryNormalizerModule (upval), DefaultItem (copy), ItemOverrides (copy), p9 (copy), P18 (copy), buildItemsFromEntries (upval), OrderedIdentifiers (copy), p8 (copy), CaptureErrorContextResult (copy), p10 (copy), DeferItemBuild (copy), CompileComponentListModule (upval), SduiParseHelpersModule (upval)
			local Success, Result = pcall(function()
				-- upvalues: Callback1 (upval), p14 (copy), SduiListEntryNormalizerModule (upval), DefaultItem (upval), ItemOverrides (upval), p9 (upval), P18 (upval), buildItemsFromEntries (upval), OrderedIdentifiers (upval), p8 (upval), CaptureErrorContextResult (upval), p10 (upval), DeferItemBuild (upval), CompileComponentListModule (upval)
				local Section = Callback1(p14)._section
				
				if typeof(Section) ~= "table" then
					return {}
				end
				local CellsFunction = Section.cells
				
				if typeof(CellsFunction) ~= "function" then
					return {}
				end
				local CellsResult = CellsFunction(p14)
				
				if #CellsResult == 0 then
					return {}
				end
				local Items = {}
				local Buffer = table.create(#CellsResult, 0)
				
				for i, value in CellsResult do
					if value.item ~= nil then
						table.insert(Items, value.item)
						Buffer[i] = #Items
					end
				end
				local ItemsFromEntries, ItemsFromEntries2 = buildItemsFromEntries(SduiListEntryNormalizerModule.normalizeBoundData(Items, DefaultItem, ItemOverrides, p9, P18), OrderedIdentifiers, nil, nil, Callback1, p8, p9, CaptureErrorContextResult, p10, p14, DeferItemBuild, nil, nil)
				
				if #ItemsFromEntries ~= #Items then
					CompileComponentListModule.report(CaptureErrorContextResult, p9, `Pool-backed ComponentList dropped {#Items - #ItemsFromEntries} of {#Items} items;` .. " pool templates must resolve to valid templates and must not use is_component_filtered")
				end
				local t = {}
				
				for i1, value1 in ItemsFromEntries2 do
					t[value1] = ItemsFromEntries[i1]
				end
				local List = {}
				
				for i2, value2 in CellsResult do
					local BufferEntry = Buffer[i2]
					
					if BufferEntry == 0 then
						table.insert(List, { isBlank = true })
					else
						local Entry = t[BufferEntry]
						
						if Entry ~= nil then
							Entry.realIndex = value2.realIndex
							Entry.spanOverride = value2.spanOverride
							table.insert(List, Entry)
						end
					end
				end
				return List
			end)
			
			if Success then
				return { data = Result }
			else
				CompileComponentListModule.report(CaptureErrorContextResult, p9, `Failed to build ComponentList from pool source: {SduiParseHelpersModule.stringifyValue(Result)}`)
				
				return { data = {} }
			end
		end)
		local T = PropResultCategory
		T = T.PropSignal
		
		return CreateComputed, T
	end
end