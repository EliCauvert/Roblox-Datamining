local SduiBuilder = script:FindFirstAncestor("SduiBuilder")
local Parent = SduiBuilder.Parent
local HostFlagsModule = require(Parent.PlatformFlags.hostFlags)
local DataStatus = require(Parent.Data.DataStatus).DataStatus
local SduiClientBindingBuilderModule = require(SduiBuilder.SduiClientBindingBuilder)
local SduiPropUtilitiesModule = require(SduiBuilder.PropBuilder.SduiPropUtilities)
local SduiErrorsModule = require(SduiBuilder.SduiErrors)
local AddSduiErrorContextFieldsModule = require(SduiBuilder.addSduiErrorContextFields)
local SduiLoggerModule = require(SduiBuilder.SduiLogger)
local SduiParseHelpersModule = require(SduiBuilder.SduiParseHelpers)
local RepeatedEntriesModule = require(SduiBuilder.PropBuilder.repeatedEntries)
local PropResultCategory = require(SduiBuilder.SduiClientBindingTypes).PropResultCategory

local function buildRepeatedProp(p1, p2, p3, p4, p5, p6, Callback, _, p7, Tbl, p8)
	-- upvalues: SduiClientBindingBuilderModule (copy), SduiPropUtilitiesModule (copy), PropResultCategory (copy), RepeatedEntriesModule (copy), DataStatus (copy), HostFlagsModule (copy), SduiParseHelpersModule (copy), AddSduiErrorContextFieldsModule (copy), SduiLoggerModule (copy), SduiErrorsModule (copy), buildRepeatedProp (copy)
	local CurrentComponentType = p5.currentComponentType
	local CurrentParserName = p5.currentParserName
	
	if p1 == "literal" then
		if typeof(p2) ~= "table" then
			error("buildRepeatedProp: propDefinitionValue must be a table for literal type")
		end
		local Array = p2.array
		
		if Array == nil then
			error("buildRepeatedProp: wrapper message must have 'array' field")
		end
		if typeof(Array) ~= "table" then
			error("buildRepeatedProp: array field must be a table/array")
		end
		if p7 == nil or p7.table == nil or Tbl == nil then
			return SduiPropUtilitiesModule.generateTablePropSignalValue(Array, p3, p5, p6, p4, SduiClientBindingBuilderModule.buildPropTable, Callback, p8), PropResultCategory.PropSignal
		else
			local InstantiatePropTableResult, InstantiatePropTableResult2, InstantiatePropTableResult3 = SduiClientBindingBuilderModule.instantiatePropTable(p7.table, Tbl, p3, p4, p5, p6)
			
			return SduiPropUtilitiesModule.createTablePropSignal(InstantiatePropTableResult, InstantiatePropTableResult2, InstantiatePropTableResult3, p3, p5, p6, p4, SduiClientBindingBuilderModule.buildPropTable, Callback, p8), PropResultCategory.PropSignal
		end
	else
		if p1 == "binding_path" then
			local Kind = nil
			local Kind1 = nil
			
			return SduiPropUtilitiesModule.generateDynamicBindingPropValue(p2, p3, p5, p4, function(p9, p10)
				-- upvalues: SduiClientBindingBuilderModule (upval), p3 (copy), p4 (copy), p5 (copy), p6 (copy), SduiPropUtilitiesModule (upval), p8 (copy), Callback (copy), Kind (ref), RepeatedEntriesModule (upval), Kind1 (ref)
				local PropTable, PropTable2, PropTable3 = SduiClientBindingBuilderModule.buildPropTable(p9, p3, p4, p5, p6)
				local ResolveTablePropValueResult, ResolveTablePropValueResult2 = SduiPropUtilitiesModule.resolveTablePropValue(p10, PropTable, PropTable2, PropTable3, p3, p5, p6, p4, SduiClientBindingBuilderModule.buildPropTable)
				local ResolveTablePropValueResult1 = ResolveTablePropValueResult
				
				if ResolveTablePropValueResult ~= nil then
					if p8 and Callback ~= nil then
						local ParseKeptResult, ParseKeptResult2 = RepeatedEntriesModule.parseKept(Kind, Kind1, ResolveTablePropValueResult, Callback)
						Kind = ParseKeptResult2
						ResolveTablePropValueResult1 = ParseKeptResult
						Kind1 = ResolveTablePropValueResult1
					elseif Callback ~= nil then
						ResolveTablePropValueResult1 = Callback(ResolveTablePropValueResult)
					end
				end
				return ResolveTablePropValueResult1, ResolveTablePropValueResult2
			end), PropResultCategory.PropSignal
		end
		if p1 == "array_map" then
			local Kind = p2.kind
			
			if Kind then
				Kind = p2.kind
				Kind = Kind.type
			end
			local Kind1 = p2.kind
			
			if Kind1 then
				Kind1 = p2.kind
				Kind1 = Kind1.value
			end
			local ItemHydrationSpecs = p2.item_hydration_specs
			local FieldMap = p2.field_map
			
			if FieldMap == nil then
				error("buildRepeatedProp array_map: missing field_map")
			end
			local FieldMap1 = if p7 == nil then nil else p7.fieldMap
			
			local function buildFieldMap(_, DataBindingSources, InputData, p9, p10)
				-- upvalues: Tbl (copy), SduiClientBindingBuilderModule (upval), FieldMap1 (copy)
				local Copy = table.clone(Tbl)
				Copy.inputData = InputData
				Copy.dataBindingSources = DataBindingSources
				
				return SduiClientBindingBuilderModule.instantiatePropTable(FieldMap1, Copy, DataBindingSources, InputData, p9, p10)
			end
			
			local BuildPropTable = if FieldMap1 == nil or Tbl == nil then SduiClientBindingBuilderModule.buildPropTable else buildFieldMap
			local v1 = nil
			local v2 = nil
			local SignalForResult = nil
			
			return function(p9)
				-- upvalues: SduiPropUtilitiesModule (upval), Kind (copy), Kind1 (copy), p3 (copy), p4 (copy), p5 (copy), DataStatus (upval), HostFlagsModule (upval), ItemHydrationSpecs (copy), FieldMap (copy), p6 (copy), BuildPropTable (copy), p8 (copy), Callback (copy), RepeatedEntriesModule (upval), v1 (ref), v2 (ref), SignalForResult (ref), SduiParseHelpersModule (upval), CurrentComponentType (copy), CurrentParserName (copy), AddSduiErrorContextFieldsModule (upval), SduiLoggerModule (upval), SduiErrorsModule (upval)
				local Success, Result = pcall(function()
					-- upvalues: SduiPropUtilitiesModule (upval), Kind (upval), Kind1 (upval), p9 (copy), p3 (upval), p4 (upval), p5 (upval), DataStatus (upval), HostFlagsModule (upval), ItemHydrationSpecs (upval), FieldMap (upval), p6 (upval), BuildPropTable (upval), p8 (upval), Callback (upval), RepeatedEntriesModule (upval), v1 (upval), v2 (upval)
					local ResolveSourceArrayResult, ResolveSourceArrayResult2 = SduiPropUtilitiesModule.resolveSourceArray(Kind, Kind1, p9, p3, p4, p5)
					
					if ResolveSourceArrayResult == nil and ResolveSourceArrayResult2 == DataStatus.NotReady and HostFlagsModule().FFlagSduiArrayMapEmptyWhileHydrationNotReady then
						return {}
					end
					if ResolveSourceArrayResult == nil then
						error("buildRepeatedProp array_map: source array resolved to nil")
					end
					local MapArrayWithFieldMapResult = SduiPropUtilitiesModule.mapArrayWithFieldMap(ResolveSourceArrayResult, ItemHydrationSpecs or {}, FieldMap, p5, p6, p9, BuildPropTable)
					
					if p8 and Callback ~= nil then
						local ParseKeptResult, ParseKeptResult2 = RepeatedEntriesModule.parseKept(v1, v2, MapArrayWithFieldMapResult, Callback)
						v1 = ParseKeptResult2
						v2 = ParseKeptResult
						
						return ParseKeptResult
					else
						return if Callback == nil then MapArrayWithFieldMapResult else Callback(MapArrayWithFieldMapResult)
					end
				end)
				
				if not Success then
					local config = {
						message = `Failed to build array_map: {SduiParseHelpersModule.stringifyValue(Result)}`,
						name = p5.debugName,
						componentType = CurrentComponentType,
						parserName = CurrentParserName
					}
					AddSduiErrorContextFieldsModule(config, p5.errorContext)
					SduiLoggerModule.reportError(SduiErrorsModule.SduiErrorType.FailedToParseProp, config, p5.appPage)
					
					return { data = {} }
				elseif p8 then
					SignalForResult = RepeatedEntriesModule.signalFor(SignalForResult, Result, nil)
					
					return SignalForResult
				else
					return { data = Result }
				end
			end, PropResultCategory.PropSignal
		elseif p1 == "conditional" then
			local Kind = SduiPropUtilitiesModule
			Kind = Kind.generateConditionalPropValue
			local Kind1 = p2
			local v1 = Callback
			local v2 = nil
			local SignalForResult = if p7 then p7.optionNested else nil
			Kind = Kind(Kind1, p3, p5, p6, p4, buildRepeatedProp, v1, v2, SignalForResult, Tbl, p8)
			Kind1 = Kind
			
			return Kind1, PropResultCategory.PropSignal
		else
			local Kind = nil
			local Kind1 = PropResultCategory
			Kind1 = Kind1.Failed
			
			return Kind, Kind1
		end
	end
end

return buildRepeatedProp