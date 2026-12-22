local SduiBuilder = script:FindFirstAncestor("SduiBuilder")
local Parent = SduiBuilder.Parent
local _ = require(Parent.ServiceContractsProto)
local SignalsModule = require(Parent.Signals)
local TypedCryoModule = require(Parent.TypedCryo.TypedCryo)
local TypedTutilsModule = require(Parent.TypedTutils.TypedTutils)
local CompiledInputsModule = require(SduiBuilder.PropBuilder.compiledInputs)
local BuildInputsForNestedComponentModule = require(SduiBuilder.PropBuilder.buildInputsForNestedComponent)
local BuildComponentListModule = require(SduiBuilder.PropBuilder.buildComponentList)
local SduiClientBindingTypesModule = require(SduiBuilder.SduiClientBindingTypes)
local SduiClientBindingBuilderModule = require(SduiBuilder.SduiClientBindingBuilder)
local SduiPropUtilitiesModule = require(SduiBuilder.PropBuilder.SduiPropUtilities)
local SplitDottedPathModule = require(SduiBuilder.splitDottedPath)
local SduiLoggerModule = require(SduiBuilder.SduiLogger)
local SduiErrorsModule = require(SduiBuilder.SduiErrors)
local AddSduiErrorContextFieldsModule = require(SduiBuilder.addSduiErrorContextFields)
local SduiParseHelpersModule = require(SduiBuilder.SduiParseHelpers)
local JoinFunction = TypedCryoModule.Dictionary.join
local BuildConfigForComponentFunction = SduiClientBindingBuilderModule.buildConfigForComponent
local PropResultCategory = SduiClientBindingTypesModule.PropResultCategory
local t = {}
local Frozen = table.freeze({})

local function noInputData(_)
	-- upvalues: Frozen (copy)
	return Frozen
end

local function buildItemList(ResolveTemplateFromDataResult, List, Inputs, Inputs1, Callback, p1, p2, PropSignal, p3, p4, Enabled, RobloxComponent)
	-- upvalues: SduiPropUtilitiesModule (copy), SignalsModule (copy), JoinFunction (copy), t (copy), CompiledInputsModule (copy), BuildInputsForNestedComponentModule (copy), SduiParseHelpersModule (copy), AddSduiErrorContextFieldsModule (copy), SduiLoggerModule (copy), SduiErrorsModule (copy), BuildConfigForComponentFunction (copy)
	local List1 = {}
	
	for i, value in List do
		local Flag = nil
		local RobloxComponent1 = RobloxComponent
		local InlineComponent = nil
		
		if value and value.inline_component ~= nil then
			InlineComponent = value.inline_component
			Flag = true
			RobloxComponent1 = nil
		elseif value and value.roblox_component and value.roblox_component ~= "" then
			local TemplateForRobloxComponent = p1.getTemplateForRobloxComponent(value.roblox_component)
			RobloxComponent1 = if TemplateForRobloxComponent then value.roblox_component else RobloxComponent
			InlineComponent = TemplateForRobloxComponent or ResolveTemplateFromDataResult
			Flag = false
		else
			InlineComponent = ResolveTemplateFromDataResult
			Flag = Enabled == true
		end
		if PropSignal and PropSignal[i] then
			local PropSignalEntry = PropSignal[i]
			
			if SduiPropUtilitiesModule.isComponentVisible(PropSignalEntry, p4) then
				table.insert(List1, PropSignalEntry)
			end
		else
			local ConfigForComponent = BuildConfigForComponentFunction(InlineComponent, if Flag or Inputs then SignalsModule.createComputed(function(p5)
				-- upvalues: Flag (ref), JoinFunction (upval), Callback (copy), value (copy), t (upval), Inputs (copy), CompiledInputsModule (upval), BuildInputsForNestedComponentModule (upval), p3 (copy), p1 (copy), Inputs1 (copy), SduiParseHelpersModule (upval), AddSduiErrorContextFieldsModule (upval), SduiLoggerModule (upval), SduiErrorsModule (upval)
				if Flag then
					return JoinFunction(Callback(p5), value or t)
				end
				local DraftOfResult1 = nil
				if Inputs then
					local DraftOfResult = CompiledInputsModule.draftOf(value)
					DraftOfResult1 = DraftOfResult
					local Success, Result = pcall(function()
						-- upvalues: BuildInputsForNestedComponentModule (upval), Callback (upval), Inputs (upval), p3 (upval), p5 (copy), DraftOfResult (copy), p1 (upval), Inputs1 (upval)
						BuildInputsForNestedComponentModule(Callback, Inputs, p3, p5, DraftOfResult, p1, Inputs1)
					end)
					
					if not Success then
						local config = {
							message = `Failed to build inputs for nested component in list: {SduiParseHelpersModule.stringifyValue(Result)}`,
							name = p1.debugName,
							componentType = p1.currentComponentType,
							parserName = p1.currentParserName
						}
						AddSduiErrorContextFieldsModule(config, p1.errorContext)
						SduiLoggerModule.reportError(SduiErrorsModule.SduiErrorType.FailedToParseProp, config, p1.appPage)
						
						return DraftOfResult1
					end
				else
					DraftOfResult1 = value
				end
				return DraftOfResult1
			end) else function(_)
				-- upvalues: value (copy)
				return value
			end, p1, p2, nil, if Flag then p3 else nil, nil, RobloxComponent1, if typeof(value) == "table" then value.identifier else nil)
			
			if ConfigForComponent and SduiPropUtilitiesModule.isComponentVisible(ConfigForComponent, p4) then
				table.insert(List1, ConfigForComponent)
			end
		end
	end
	return List1
end

local function buildOrderedTemplateDataList(p5, p6, Callback, p7, p8, TemplateInputs)
	-- upvalues: SplitDottedPathModule (copy), SignalsModule (copy), SduiPropUtilitiesModule (copy), AddSduiErrorContextFieldsModule (copy), SduiLoggerModule (copy), SduiErrorsModule (copy), CompiledInputsModule (copy), BuildInputsForNestedComponentModule (copy), TypedTutilsModule (copy), BuildConfigForComponentFunction (copy), SduiParseHelpersModule (copy), PropResultCategory (copy)
	local EntryMapPath = p5.entry_map_path
	local EntryOrder = p5.entry_order
	local TemplateDataMap = p5.template_data_map
	
	if EntryOrder == nil then
		error("Missing entry_order in ordered_template_data")
	end
	if TemplateDataMap == nil or typeof(TemplateDataMap) ~= "table" then
		error("Missing or invalid template_data_map in ordered_template_data")
	end
	local SplitDottedPathModuleResult = if EntryMapPath and EntryMapPath ~= "" then SplitDottedPathModule(EntryMapPath) else nil
	local Kind = if EntryOrder then EntryOrder.kind else nil
	local SplitDottedPathModuleResult1 = if Kind and Kind.type == "binding_path" then SplitDottedPathModule(Kind.value) else nil
	local config = { feedEntries = {}, templates = {}, configs = {} }
	local config1 = { feedEntries = {}, templates = {}, configs = {} }
	
	return SignalsModule.createComputed(function(p9)
		-- upvalues: config1 (ref), SplitDottedPathModuleResult1 (copy), SduiPropUtilitiesModule (upval), p6 (copy), Callback (copy), p7 (copy), Kind (copy), SplitDottedPathModuleResult (copy), TemplateDataMap (copy), AddSduiErrorContextFieldsModule (upval), SduiLoggerModule (upval), SduiErrorsModule (upval), config (ref), SignalsModule (upval), CompiledInputsModule (upval), BuildInputsForNestedComponentModule (upval), TemplateInputs (copy), TypedTutilsModule (upval), BuildConfigForComponentFunction (upval), p8 (copy), SduiParseHelpersModule (upval)
		local Success, Result = pcall(function()
			-- upvalues: config1 (upval), SplitDottedPathModuleResult1 (upval), SduiPropUtilitiesModule (upval), p9 (copy), p6 (upval), Callback (upval), p7 (upval), Kind (upval), SplitDottedPathModuleResult (upval), TemplateDataMap (upval), AddSduiErrorContextFieldsModule (upval), SduiLoggerModule (upval), SduiErrorsModule (upval), config (upval), SignalsModule (upval), CompiledInputsModule (upval), BuildInputsForNestedComponentModule (upval), TemplateInputs (upval), TypedTutilsModule (upval), BuildConfigForComponentFunction (upval), p8 (upval), SduiParseHelpersModule (upval)
			table.clear(config1.feedEntries)
			table.clear(config1.templates)
			table.clear(config1.configs)
			local Items = nil
			
			if SplitDottedPathModuleResult1 then
				Items = SduiPropUtilitiesModule.resolveBindingPathValue(p9, SplitDottedPathModuleResult1, p6, Callback, nil, nil, p7)
			elseif Kind and Kind.type == "literal" then
				Items = Kind.value and Kind.value.items
			end
			if Items == nil then
				error("entry_order resolved to nil in ordered_template_data")
			end
			local ResolveBindingPathValueResult = if SplitDottedPathModuleResult then SduiPropUtilitiesModule.resolveBindingPathValue(p9, SplitDottedPathModuleResult, p6, Callback, nil, nil, p7) else nil
			local List = {}
			
			for _, item in Items do
				local Identifier = if typeof(item) == "table" then item.identifier else item
				
				if Identifier ~= nil and Identifier ~= "" then
					local TemplateData = TemplateDataMap[Identifier]
					local ResolveBindingPathValueResultEntry = if ResolveBindingPathValueResult then ResolveBindingPathValueResult[Identifier] else nil
					local InlineComponent = if TemplateData then TemplateData.inline_component else nil
					local RobloxComponent = if ResolveBindingPathValueResultEntry and ResolveBindingPathValueResultEntry.roblox_component and ResolveBindingPathValueResultEntry.roblox_component ~= "" then ResolveBindingPathValueResultEntry.roblox_component elseif TemplateData and TemplateData.roblox_component then TemplateData.roblox_component else nil
					
					if RobloxComponent == nil and InlineComponent == nil then
						local config2 = {
							message = `No roblox_component or inline_component for identifier "{Identifier}" in ordered_template_data (not in template_data_map or feed entry)`,
							name = p7.debugName,
							componentType = p7.currentComponentType,
							parserName = p7.currentParserName
						}
						AddSduiErrorContextFieldsModule(config2, p7.errorContext)
						SduiLoggerModule.reportError(SduiErrorsModule.SduiErrorType.UnknownTemplateDataIdentifier, config2, p7.appPage)
					else
						local Success, Result = pcall(function()
							-- upvalues: SduiPropUtilitiesModule (upval), RobloxComponent (copy), InlineComponent (copy), p7 (upval), config (upval), Identifier (copy), config1 (upval), ResolveBindingPathValueResultEntry (copy), TemplateData (copy), SignalsModule (upval), CompiledInputsModule (upval), Callback (upval), BuildInputsForNestedComponentModule (upval), p6 (upval), TemplateInputs (upval), TypedTutilsModule (upval), BuildConfigForComponentFunction (upval), p8 (upval)
							local ResolveTemplateResult = SduiPropUtilitiesModule.resolveTemplate(RobloxComponent, InlineComponent, p7)
							local Template = config.templates[Identifier]
							local NoTemplate = config1.templates[Identifier] == nil
							
							if NoTemplate and Template ~= nil and config.feedEntries[Identifier] == ResolveBindingPathValueResultEntry and Template == ResolveTemplateResult then
								local Config = config.configs[Identifier]
								config1.feedEntries[Identifier] = ResolveBindingPathValueResultEntry
								config1.templates[Identifier] = Template
								config1.configs[Identifier] = Config
								
								return Config
							end
							local HasInlineComponent = InlineComponent ~= nil
							local Inputs = if TemplateData then TemplateData.inputs else nil
							
							local function _(p10)
								-- upvalues: ResolveBindingPathValueResultEntry (upval)
								if ResolveBindingPathValueResultEntry then
									local Value = if ResolveBindingPathValueResultEntry.input_data and ResolveBindingPathValueResultEntry.input_data.kind and ResolveBindingPathValueResultEntry.input_data.kind.value then ResolveBindingPathValueResultEntry.input_data.kind.value else nil
									
									if typeof(Value) == "table" then
										for i, value in Value do
											p10[i] = value
										end
									end
								end
							end
							
							if HasInlineComponent or Inputs then
								local Computed: (any) -> any = SignalsModule.createComputed(function(p11)
									-- upvalues: HasInlineComponent (copy), CompiledInputsModule (upval), Callback (upval), Inputs (copy), BuildInputsForNestedComponentModule (upval), p6 (upval), p7 (upval), TemplateInputs (upval), Identifier (upval), ResolveBindingPathValueResultEntry (upval)
									local DraftOfResult = nil
									if HasInlineComponent then
										DraftOfResult = CompiledInputsModule.draftOf(Callback(p11))
									else
										DraftOfResult = {}
										
										if Inputs then
											BuildInputsForNestedComponentModule(Callback, Inputs, p6, p11, DraftOfResult, p7, if TemplateInputs then TemplateInputs[Identifier] else nil)
										end
									end
									if ResolveBindingPathValueResultEntry then
										local Value = if ResolveBindingPathValueResultEntry.input_data and ResolveBindingPathValueResultEntry.input_data.kind and ResolveBindingPathValueResultEntry.input_data.kind.value then ResolveBindingPathValueResultEntry.input_data.kind.value else nil
										
										if typeof(Value) == "table" then
											for i, value in Value do
												DraftOfResult[i] = value
											end
										end
									end
									return DraftOfResult
								end, TypedTutilsModule.shallowEqual)
							else
								local t = {}
								
								if ResolveBindingPathValueResultEntry then
									local Value = if ResolveBindingPathValueResultEntry.input_data and ResolveBindingPathValueResultEntry.input_data.kind and ResolveBindingPathValueResultEntry.input_data.kind.value then ResolveBindingPathValueResultEntry.input_data.kind.value else nil
									
									if typeof(Value) == "table" then
										for i, value in Value do
											t[i] = value
										end
									end
								end
								local function Computed(_)
									-- upvalues: t (copy)
									return t
								end
							end
							local ConfigForComponent = BuildConfigForComponentFunction(ResolveTemplateResult, Computed, p7, p8, nil, if HasInlineComponent then p6 else nil, nil, if HasInlineComponent then nil else RobloxComponent, Identifier)
							
							if NoTemplate then
								config1.feedEntries[Identifier] = ResolveBindingPathValueResultEntry
								config1.templates[Identifier] = ResolveTemplateResult
								config1.configs[Identifier] = ConfigForComponent
							end
							return ConfigForComponent
						end)
						
						if not Success then
							local config4 = {
								message = `Failed to build ordered_template_data entry for identifier {Identifier}: {SduiParseHelpersModule.stringifyValue(Result)}`,
								name = p7.debugName,
								componentType = p7.currentComponentType,
								parserName = p7.currentParserName
							}
							AddSduiErrorContextFieldsModule(config4, p7.errorContext)
							SduiLoggerModule.reportError(SduiErrorsModule.SduiErrorType.FailedToParseProp, config4, p7.appPage)
						elseif Result and SduiPropUtilitiesModule.isComponentVisible(Result, p9) then
							table.insert(List, Result)
						end
					end
				end
			end
			local config3 = config
			config = config1
			config1 = config3
			
			return List
		end)
		
		if Success then
			return { data = Result }
		else
			local config2 = {
				message = `Failed to build ordered_template_data component list: {SduiParseHelpersModule.stringifyValue(Result)}`,
				name = p7.debugName,
				componentType = p7.currentComponentType,
				parserName = p7.currentParserName
			}
			AddSduiErrorContextFieldsModule(config2, p7.errorContext)
			SduiLoggerModule.reportError(SduiErrorsModule.SduiErrorType.FailedToParseProp, config2, p7.appPage)
			
			return { data = {} }
		end
	end), PropResultCategory.PropSignal
end

local function buildLazyNestedComponentListProp(p10, p11, p12, p13, p14, p15, _, _, p16, p17)
	-- upvalues: SduiPropUtilitiesModule (copy), buildItemList (copy), SignalsModule (copy), TypedTutilsModule (copy), PropResultCategory (copy), noInputData (copy), BuildInputsForNestedComponentModule (copy), SduiParseHelpersModule (copy), AddSduiErrorContextFieldsModule (copy), SduiLoggerModule (copy), SduiErrorsModule (copy), BuildConfigForComponentFunction (copy), buildOrderedTemplateDataList (copy), buildLazyNestedComponentListProp (copy), BuildComponentListModule (copy)
	local CurrentComponentType = p14.currentComponentType
	local CurrentParserName = p14.currentParserName
	
	if p10 == "array_map" then
		local ResolveTemplateFromDataResult = SduiPropUtilitiesModule.resolveTemplateFromData(p11, p14)
		local BindingPath = p11.binding_path
		
		if BindingPath == nil or BindingPath == "" then
			error(`No bindingPath specified for roblox_component {p11.roblox_component}`)
		end
		local HasInlineComponent = p11.inline_component ~= nil
		local PropSignal = nil
		
		return SignalsModule.createComputed(SduiPropUtilitiesModule.generateDynamicBindingPropValue(BindingPath, p12, p14, p13, function(p18, p19)
			-- upvalues: PropSignal (ref), buildItemList (upval), ResolveTemplateFromDataResult (copy), p11 (copy), p16 (copy), p13 (copy), p14 (copy), p15 (copy), p12 (copy), HasInlineComponent (copy)
			PropSignal = buildItemList(ResolveTemplateFromDataResult, p18, p11.inputs, if p16 then p16.inputs else nil, p13, p14, p15, PropSignal, p12, p19, HasInlineComponent, if HasInlineComponent then nil else p11.roblox_component)
			
			return PropSignal
		end), TypedTutilsModule.shallowEqual), PropResultCategory.PropSignal
	elseif p10 == "item_list" then
		if typeof(p11) ~= "table" then
			local PropSignal = typeof
			PropSignal = PropSignal(p11)
			error(`Missing or invalid templateDataList {PropSignal}`)
		end
		local Items = p11.items
		
		if typeof(Items) ~= "table" then
			error(`Missing or invalid templateDataList.items {typeof(p11)}`)
		end
		local PropSignal = PropResultCategory
		PropSignal = PropSignal.PropSignal
		
		return SignalsModule.createComputed(function(p18)
			-- upvalues: Items (copy), SduiPropUtilitiesModule (upval), p14 (copy), p13 (copy), noInputData (upval), SignalsModule (upval), BuildInputsForNestedComponentModule (upval), p12 (copy), p16 (copy), SduiParseHelpersModule (upval), CurrentComponentType (copy), CurrentParserName (copy), AddSduiErrorContextFieldsModule (upval), SduiLoggerModule (upval), SduiErrorsModule (upval), BuildConfigForComponentFunction (upval), p15 (copy)
			local Success, Result = pcall(function()
				-- upvalues: Items (upval), SduiPropUtilitiesModule (upval), p14 (upval), p13 (upval), noInputData (upval), SignalsModule (upval), BuildInputsForNestedComponentModule (upval), p12 (upval), p16 (upval), SduiParseHelpersModule (upval), CurrentComponentType (upval), CurrentParserName (upval), AddSduiErrorContextFieldsModule (upval), SduiLoggerModule (upval), SduiErrorsModule (upval), BuildConfigForComponentFunction (upval), p15 (upval), p18 (copy)
				local List = {}
				
				for i, item in Items do
					local HasInlineComponent = item.inline_component ~= nil
					local Inputs = item.inputs
					local ConfigForComponent = BuildConfigForComponentFunction(SduiPropUtilitiesModule.resolveTemplateFromData(item, p14), if HasInlineComponent then p13 elseif Inputs then SignalsModule.createComputed(function(p19)
						-- upvalues: Inputs (copy), BuildInputsForNestedComponentModule (upval), p13 (upval), p12 (upval), p14 (upval), p16 (upval), i (copy), SduiParseHelpersModule (upval), CurrentComponentType (upval), CurrentParserName (upval), AddSduiErrorContextFieldsModule (upval), SduiLoggerModule (upval), SduiErrorsModule (upval)
						local t = {}
						
						if Inputs then
							local Success, Result = pcall(function()
								-- upvalues: BuildInputsForNestedComponentModule (upval), p13 (upval), Inputs (upval), p12 (upval), p19 (copy), t (copy), p14 (upval), p16 (upval), i (upval)
								BuildInputsForNestedComponentModule(p13, Inputs, p12, p19, t, p14, if p16 and p16.itemInputs then p16.itemInputs[i] else nil)
							end)
							
							if not Success then
								local config = {
									message = `Failed to build inputs for nested component in item_list: {SduiParseHelpersModule.stringifyValue(Result)}`,
									name = p14.debugName,
									componentType = CurrentComponentType,
									parserName = CurrentParserName
								}
								AddSduiErrorContextFieldsModule(config, p14.errorContext)
								SduiLoggerModule.reportError(SduiErrorsModule.SduiErrorType.FailedToParseProp, config, p14.appPage)
							end
						end
						return t
					end) else noInputData, p14, p15, nil, if HasInlineComponent then p12 else nil, nil, if HasInlineComponent then nil else item.roblox_component)
					
					if ConfigForComponent and SduiPropUtilitiesModule.isComponentVisible(ConfigForComponent, p18) then
						table.insert(List, ConfigForComponent)
					end
				end
				return List
			end)
			
			if Success then
				return { data = Result }
			else
				local config = {
					message = `Failed to build item_list component list: {SduiParseHelpersModule.stringifyValue(Result)}`,
					name = p14.debugName,
					componentType = CurrentComponentType,
					parserName = CurrentParserName
				}
				AddSduiErrorContextFieldsModule(config, p14.errorContext)
				SduiLoggerModule.reportError(SduiErrorsModule.SduiErrorType.FailedToParseProp, config, p14.appPage)
				
				return { data = {} }
			end
		end), PropSignal
	elseif p10 == "ordered_template_data" then
		local PropSignal = p13
		
		return buildOrderedTemplateDataList(p11, p12, PropSignal, p14, p15, if p16 then p16.templateInputs else nil)
	elseif p10 == "conditional" then
		local PropSignal = p14
		
		return SduiPropUtilitiesModule.generateConditionalPropValue(p11, p12, PropSignal, p15, p13, buildLazyNestedComponentListProp, nil, nil, if p16 then p16.optionNested else nil, p17), PropResultCategory.PropSignal
	elseif p10 == "component_list" then
		local PropSignal = p12
		
		return BuildComponentListModule(p10, p11, PropSignal, p13, p14, p15, if p16 then p16.componentList else nil)
	else
		local PropSignal = p10
		error(`Could not build prop. Unknown propDefinitionType: {PropSignal}`)
	end
end

return buildLazyNestedComponentListProp