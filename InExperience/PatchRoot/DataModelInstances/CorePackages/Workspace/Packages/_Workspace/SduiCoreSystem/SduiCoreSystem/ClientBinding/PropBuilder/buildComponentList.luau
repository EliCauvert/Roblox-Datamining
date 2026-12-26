-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 6.5ms ]]

local SduiCoreSystem = script:FindFirstAncestor("SduiCoreSystem")
local Parent = SduiCoreSystem.Parent
local FFlagSduiErrorPaths = require(Parent.SharedFlags).FFlagSduiErrorPaths
local SignalsModule = require(Parent.Signals)
local _ = require(SduiCoreSystem.SduiBuilderTypes)
local SduiClientBindingTypesModule = require(SduiCoreSystem.ClientBinding.SduiClientBindingTypes)
local SduiPropUtilsModule = require(SduiCoreSystem.ClientBinding.PropBuilder.SduiPropUtils)
local SduiLoggerModule = require(SduiCoreSystem.SduiLogger)
local SduiErrorsModule = require(SduiCoreSystem.SduiErrors)
local AddSduiErrorContextFieldsModule = require(SduiCoreSystem.addSduiErrorContextFields)
local SduiParseHelpersModule = require(SduiCoreSystem.SduiParseHelpers)
local SduiListEntryNormalizerModule = require(SduiCoreSystem.ClientBinding.PropBuilder.SduiListEntryNormalizer)
local SduiListEntrySorterModule = require(SduiCoreSystem.ClientBinding.PropBuilder.SduiListEntrySorter)
local SduiListEntryRendererModule = require(SduiCoreSystem.ClientBinding.PropBuilder.SduiListEntryRenderer)
local SduiPoolEntryHelpersModule = require(SduiCoreSystem.ClientBinding.PropBuilder.SduiPoolEntryHelpers)
local _ = require(SduiCoreSystem.ClientBinding.SduiPoolStoreTypes)
local FFlagSduiPerSectionPoolSizing = require(Parent.SharedFlags).FFlagSduiPerSectionPoolSizing
local FFlagSduiComponentListReuseByEntryIndexModule = require(SduiCoreSystem.ClientBinding.PropBuilder.FFlagSduiComponentListReuseByEntryIndex)
local PropResultCategory = SduiClientBindingTypesModule.PropResultCategory

local function canSorterReorder(List, p1): boolean
	if p1 ~= nil then
		return true
	end
	for _, Value in List do
		if Value.sortRankProp ~= nil then
			return true
		end
	end
	return false
end

local function buildItemsFromEntries(NormalizeBoundDataResult, OrderedIdentifiers, p2, p3, p4, p5, CaptureErrorContextResult, p6, p7, DeferItemBuild, Callback, PoolEntryConfigs)
	-- upvalues: SduiListEntrySorterModule (copy), SduiPoolEntryHelpersModule (copy), FFlagSduiPerSectionPoolSizing (copy), SduiListEntryRendererModule (copy)
	if p2 ~= nil then
		local Flag = nil
		if OrderedIdentifiers == nil then
			Flag = false
			
			for _, Value in NormalizeBoundDataResult do
				if Value.sortRankProp ~= nil then
					Flag = true
					break
				end
			end
		else
			Flag = true
		end
		if Flag then
			p2 = nil
		end
	end
	local ApplyOrderResult = SduiListEntrySorterModule.applyOrder(NormalizeBoundDataResult, OrderedIdentifiers, p7, p4, p3, p5, p6)
	local InputSlicer = nil
	local EntryConfigExtrasFn = nil
	local PoolSections = SduiPoolEntryHelpersModule.computePoolSections(ApplyOrderResult, if FFlagSduiPerSectionPoolSizing then PoolEntryConfigs else nil)
	
	if Callback ~= nil or SduiPoolEntryHelpersModule.sectionsHaveMultiRow(PoolSections) then
		local CallbackResult = if Callback == nil then nil else Callback(p7)
		local PoolEntryFns = SduiPoolEntryHelpersModule.createPoolEntryFns(PoolSections, p3, p4, p5, CaptureErrorContextResult, CallbackResult, PoolEntryConfigs)
		InputSlicer = PoolEntryFns.inputSlicer
		EntryConfigExtrasFn = PoolEntryFns.entryConfigExtrasFn
	end
	if InputSlicer == nil then
		InputSlicer = SduiListEntryRendererModule.createInputSlicer(p3, p4, p5, CaptureErrorContextResult)
	end
	return SduiListEntryRendererModule.buildEntryConfigs(ApplyOrderResult, InputSlicer, p2, p5, CaptureErrorContextResult, p6, p4, p7, DeferItemBuild, EntryConfigExtrasFn)
end

return function(_, p8, p9, Callback, p10, p11)
	-- upvalues: FFlagSduiErrorPaths (copy), AddSduiErrorContextFieldsModule (copy), SduiLoggerModule (copy), SduiErrorsModule (copy), PropResultCategory (copy), SduiListEntryRendererModule (copy), SduiPoolEntryHelpersModule (copy), SduiPropUtilsModule (copy), SduiListEntryNormalizerModule (copy), buildItemsFromEntries (copy), FFlagSduiComponentListReuseByEntryIndexModule (copy), SduiParseHelpersModule (copy), SignalsModule (copy)
	local Source = p8 and p8.source
	local DefaultItem = p8 and p8.default_item
	local OrderedIdentifiers = p8 and p8.ordered_identifiers
	local ItemOverrides = p8 and p8.item_overrides
	local DeferItemBuild = p8 and p8.defer_item_build
	
	if Source == nil then
		local Data = {
			message = "ComponentList missing source",
			name = p10.debugName,
			componentType = p10.currentComponentType,
			parserName = p10.currentParserName
		}
		
		if FFlagSduiErrorPaths then
			AddSduiErrorContextFieldsModule(Data, p10.errorContext)
		end
		SduiLoggerModule.reportError(SduiErrorsModule.SduiErrorType.FailedToParseProp, Data, p10.appPage)
		
		return function()
			return { data = {} }
		end, PropResultCategory.PropSignal
	else
		local Type = Source.type
		local Value = Source.value
		local CaptureErrorContextResult = SduiListEntryRendererModule.captureErrorContext(p10)
		local PoolConfig = p8 and p8.pool_config
		local ResolvePoolDataGetterResult = SduiPoolEntryHelpersModule.resolvePoolDataGetter(PoolConfig and PoolConfig.pool_path, p9, p10, Callback)
		local PoolEntryConfigs = SduiPoolEntryHelpersModule.buildPoolEntryConfigs(PoolConfig)
		
		if Type == "binding_path" then
			local v1 = nil
			
			return SduiPropUtilsModule.generateDynamicBindingPropValue(Value, p9, p10, Callback, function(p12, p13)
				-- upvalues: SduiListEntryNormalizerModule (upval), DefaultItem (copy), ItemOverrides (copy), p10 (copy), buildItemsFromEntries (upval), OrderedIdentifiers (copy), v1 (ref), Callback (copy), p9 (copy), CaptureErrorContextResult (copy), p11 (copy), DeferItemBuild (copy), ResolvePoolDataGetterResult (copy), PoolEntryConfigs (copy), FFlagSduiComponentListReuseByEntryIndexModule (upval)
				local ItemsFromEntries, ItemsFromEntries2 = buildItemsFromEntries(SduiListEntryNormalizerModule.normalizeBoundData(p12, DefaultItem, ItemOverrides, p10), OrderedIdentifiers, v1, Callback, p9, p10, CaptureErrorContextResult, p11, p13, DeferItemBuild, ResolvePoolDataGetterResult, PoolEntryConfigs)
				
				if not FFlagSduiComponentListReuseByEntryIndexModule then
					v1 = ItemsFromEntries
					
					return ItemsFromEntries
				end
				local T = {}
				
				for i, Value in ItemsFromEntries2 do
					T[Value] = ItemsFromEntries[i]
				end
				v1 = T
				
				return ItemsFromEntries
			end), PropResultCategory.PropSignal
		elseif Type == "literal" then
			local Items = Value and Value.items
			
			if Items == nil then
				return function()
					return { data = {} }
				end, PropResultCategory.PropSignal
			else
				return function(p14)
					-- upvalues: SduiListEntryNormalizerModule (upval), Items (copy), DefaultItem (copy), p10 (copy), buildItemsFromEntries (upval), OrderedIdentifiers (copy), Callback (copy), p9 (copy), CaptureErrorContextResult (copy), p11 (copy), DeferItemBuild (copy), ResolvePoolDataGetterResult (copy), PoolEntryConfigs (copy), SduiParseHelpersModule (upval), FFlagSduiErrorPaths (upval), AddSduiErrorContextFieldsModule (upval), SduiLoggerModule (upval), SduiErrorsModule (upval)
					local Success, Result = pcall(function()
						-- upvalues: SduiListEntryNormalizerModule (upval), Items (upval), DefaultItem (upval), p10 (upval), buildItemsFromEntries (upval), OrderedIdentifiers (upval), Callback (upval), p9 (upval), CaptureErrorContextResult (upval), p11 (upval), p14 (copy), DeferItemBuild (upval), ResolvePoolDataGetterResult (upval), PoolEntryConfigs (upval)
						return (buildItemsFromEntries(SduiListEntryNormalizerModule.normalizeLiteralItems(Items, DefaultItem, p10), OrderedIdentifiers, nil, Callback, p9, p10, CaptureErrorContextResult, p11, p14, DeferItemBuild, ResolvePoolDataGetterResult, PoolEntryConfigs))
					end)
					
					if Success then
						return { data = Result }
					end
					local Data = {
						message = `Failed to build ComponentList from literal source: {SduiParseHelpersModule.stringifyValue(Result)}`,
						name = CaptureErrorContextResult.name,
						componentType = CaptureErrorContextResult.componentType,
						parserName = CaptureErrorContextResult.parserName
					}
					
					if FFlagSduiErrorPaths then
						AddSduiErrorContextFieldsModule(Data, CaptureErrorContextResult.nodeContext)
					end
					SduiLoggerModule.reportError(SduiErrorsModule.SduiErrorType.FailedToParseProp, Data, CaptureErrorContextResult.appPage)
					
					return { data = {} }
				end, PropResultCategory.PropSignal
			end
		elseif Type == "pool" then
			return SignalsModule.createComputed(function(p14)
				-- upvalues: Callback (copy), SduiListEntryNormalizerModule (upval), DefaultItem (copy), ItemOverrides (copy), p10 (copy), buildItemsFromEntries (upval), OrderedIdentifiers (copy), p9 (copy), CaptureErrorContextResult (copy), p11 (copy), DeferItemBuild (copy), FFlagSduiErrorPaths (upval), AddSduiErrorContextFieldsModule (upval), SduiLoggerModule (upval), SduiErrorsModule (upval), SduiParseHelpersModule (upval)
				local Success, Result = pcall(function()
					-- upvalues: Callback (upval), p14 (copy), SduiListEntryNormalizerModule (upval), DefaultItem (upval), ItemOverrides (upval), p10 (upval), buildItemsFromEntries (upval), OrderedIdentifiers (upval), p9 (upval), CaptureErrorContextResult (upval), p11 (upval), DeferItemBuild (upval), FFlagSduiErrorPaths (upval), AddSduiErrorContextFieldsModule (upval), SduiLoggerModule (upval), SduiErrorsModule (upval)
					local Section = (Callback(p14) or {})._section
					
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
					
					for i, Value in CellsResult do
						if Value.item ~= nil then
							table.insert(Items, Value.item)
							Buffer[i] = #Items
						end
					end
					local ItemsFromEntries, ItemsFromEntries2 = buildItemsFromEntries(SduiListEntryNormalizerModule.normalizeBoundData(Items, DefaultItem, ItemOverrides, p10), OrderedIdentifiers, nil, Callback, p9, p10, CaptureErrorContextResult, p11, p14, DeferItemBuild, nil, nil)
					
					if #ItemsFromEntries ~= #Items then
						local Data = {
							message = `Pool-backed ComponentList dropped {#Items - #ItemsFromEntries} of {#Items} items;` .. " pool templates must resolve to valid templates and must not use is_component_filtered",
							name = CaptureErrorContextResult.name,
							componentType = CaptureErrorContextResult.componentType,
							parserName = CaptureErrorContextResult.parserName
						}
						
						if FFlagSduiErrorPaths then
							AddSduiErrorContextFieldsModule(Data, CaptureErrorContextResult.nodeContext)
						end
						SduiLoggerModule.reportError(SduiErrorsModule.SduiErrorType.FailedToParseProp, Data, CaptureErrorContextResult.appPage)
					end
					local T = {}
					
					for i, Value in ItemsFromEntries2 do
						T[Value] = ItemsFromEntries[i]
					end
					local List = {}
					
					for i1, Value1 in CellsResult do
						local BufferEntry = Buffer[i1]
						
						if BufferEntry == 0 then
							table.insert(List, { isBlank = true })
						else
							local Entry = T[BufferEntry]
							
							if Entry ~= nil then
								Entry.realIndex = Value1.realIndex
								Entry.spanOverride = Value1.spanOverride
								table.insert(List, Entry)
							end
						end
					end
					return List
				end)
				
				if Success then
					return { data = Result }
				end
				local Data = {
					message = `Failed to build ComponentList from pool source: {SduiParseHelpersModule.stringifyValue(Result)}`,
					name = CaptureErrorContextResult.name,
					componentType = CaptureErrorContextResult.componentType,
					parserName = CaptureErrorContextResult.parserName
				}
				
				if FFlagSduiErrorPaths then
					AddSduiErrorContextFieldsModule(Data, CaptureErrorContextResult.nodeContext)
				end
				SduiLoggerModule.reportError(SduiErrorsModule.SduiErrorType.FailedToParseProp, Data, CaptureErrorContextResult.appPage)
				
				return { data = {} }
			end), PropResultCategory.PropSignal
		else
			error(`Unknown ComponentList source kind: {Type}`)
		end
	end
end