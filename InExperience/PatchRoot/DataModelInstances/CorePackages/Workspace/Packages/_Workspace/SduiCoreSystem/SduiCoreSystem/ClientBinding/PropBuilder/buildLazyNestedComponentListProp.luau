-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 10.5ms ]]

local SduiCoreSystem = script:FindFirstAncestor("SduiCoreSystem")
local Parent = SduiCoreSystem.Parent
local FFlagSduiErrorPaths = require(Parent.SharedFlags).FFlagSduiErrorPaths
local CryoModule = require(Parent.Cryo)
local _ = require(Parent.ServiceContractsProto)
local SignalsModule = require(Parent.Signals)
local BuildInputsForNestedComponentModule = require(SduiCoreSystem.ClientBinding.PropBuilder.buildInputsForNestedComponent)
local BuildComponentListModule = require(SduiCoreSystem.ClientBinding.PropBuilder.buildComponentList)
local _ = require(SduiCoreSystem.SduiBuilderTypes)
local SduiClientBindingTypesModule = require(SduiCoreSystem.ClientBinding.SduiClientBindingTypes)
local BuildConfigForComponentFunction = require(SduiCoreSystem.ClientBinding.SduiClientBindingBuilder).buildConfigForComponent
local _ = require(SduiCoreSystem.ClientBinding.SduiDataBindingContentType)
local PropResultCategory = SduiClientBindingTypesModule.PropResultCategory
local SduiPropUtilsModule = require(SduiCoreSystem.ClientBinding.PropBuilder.SduiPropUtils)
local SplitDottedPathModule = require(SduiCoreSystem.ClientBinding.splitDottedPath)
local SduiLoggerModule = require(SduiCoreSystem.SduiLogger)
local SduiErrorsModule = require(SduiCoreSystem.SduiErrors)
local AddSduiErrorContextFieldsModule = require(SduiCoreSystem.addSduiErrorContextFields)
local SduiParseHelpersModule = require(SduiCoreSystem.SduiParseHelpers)
local _ = require(SduiCoreSystem.SduiComponentType)
local T = {}

local function buildItemList(ResolveTemplateFromDataResult, List, Inputs, Callback, p1, p2, p3, p4, p5, Enabled, RobloxComponent)
	-- upvalues: FFlagSduiErrorPaths (copy), SduiPropUtilsModule (copy), SignalsModule (copy), CryoModule (copy), T (copy), BuildInputsForNestedComponentModule (copy), SduiParseHelpersModule (copy), AddSduiErrorContextFieldsModule (copy), SduiLoggerModule (copy), SduiErrorsModule (copy), BuildConfigForComponentFunction (copy)
	local List1 = {}
	
	for i, Value in List do
		local Flag = nil
		local RobloxComponent1 = if FFlagSduiErrorPaths then RobloxComponent else nil
		local InlineComponent = nil
		
		if Value and Value.inline_component ~= nil then
			InlineComponent = Value.inline_component
			Flag = true
			
			if FFlagSduiErrorPaths then
				RobloxComponent1 = nil
			end
		elseif Value and Value.roblox_component and Value.roblox_component ~= "" then
			if FFlagSduiErrorPaths then
				local TemplateForRobloxComponent = p1.getTemplateForRobloxComponent(Value.roblox_component)
				RobloxComponent1 = if TemplateForRobloxComponent then Value.roblox_component else RobloxComponent
				InlineComponent = TemplateForRobloxComponent or ResolveTemplateFromDataResult
			else
				InlineComponent = p1.getTemplateForRobloxComponent(Value.roblox_component) or ResolveTemplateFromDataResult
			end
			Flag = false
		else
			InlineComponent = ResolveTemplateFromDataResult
			Flag = Enabled == true
		end
		if p3 and p3[i] then
			local v1 = p3[i]
			
			if SduiPropUtilsModule.isComponentVisible(v1, p5) then
				table.insert(List1, v1)
			end
		else
			local ConfigForComponent = BuildConfigForComponentFunction(InlineComponent, SignalsModule.createComputed(function(p6)
				-- upvalues: Flag (ref), CryoModule (upval), Callback (copy), Value (copy), T (upval), Inputs (copy), BuildInputsForNestedComponentModule (upval), p4 (copy), p1 (copy), SduiParseHelpersModule (upval), FFlagSduiErrorPaths (upval), AddSduiErrorContextFieldsModule (upval), SduiLoggerModule (upval), SduiErrorsModule (upval)
				if Flag then
					local JoinFunction = CryoModule.Dictionary.join
					local CallbackResult = Callback(p6)
					
					return JoinFunction(CallbackResult, Value or T)
				end
				local Copy = nil
				
				if Inputs then
					Copy = table.clone(Value)
					local Success, Result = pcall(function()
						-- upvalues: BuildInputsForNestedComponentModule (upval), Callback (upval), Inputs (upval), p4 (upval), p6 (copy), Copy (ref), p1 (upval)
						BuildInputsForNestedComponentModule(Callback, Inputs, p4, p6, Copy, p1)
					end)
					
					if not Success then
						local Data = {
							message = `Failed to build inputs for nested component in list: {SduiParseHelpersModule.stringifyValue(Result)}`,
							name = p1.debugName,
							componentType = p1.currentComponentType,
							parserName = p1.currentParserName
						}
						
						if FFlagSduiErrorPaths then
							AddSduiErrorContextFieldsModule(Data, p1.errorContext)
						end
						SduiLoggerModule.reportError(SduiErrorsModule.SduiErrorType.FailedToParseProp, Data, p1.appPage)
					end
				else
					Copy = Value
				end
				return Copy
			end), p1, p2, nil, if Flag then p4 else nil, nil, if FFlagSduiErrorPaths then RobloxComponent1 else nil, if FFlagSduiErrorPaths and typeof(Value) == "table" then Value.identifier else nil)
			
			if ConfigForComponent and SduiPropUtilsModule.isComponentVisible(ConfigForComponent, p5) then
				table.insert(List1, ConfigForComponent)
			end
		end
	end
	return List1
end

local function buildOrderedTemplateDataList(p6, p7, Callback, p8, p9)
	-- upvalues: SplitDottedPathModule (copy), SignalsModule (copy), SduiPropUtilsModule (copy), FFlagSduiErrorPaths (copy), AddSduiErrorContextFieldsModule (copy), SduiLoggerModule (copy), SduiErrorsModule (copy), BuildInputsForNestedComponentModule (copy), BuildConfigForComponentFunction (copy), SduiParseHelpersModule (copy), PropResultCategory (copy)
	local EntryMapPath = p6.entry_map_path
	local EntryOrder = p6.entry_order
	local TemplateDataMap = p6.template_data_map
	
	if EntryOrder == nil then
		error("Missing entry_order in ordered_template_data")
	end
	if TemplateDataMap == nil or typeof(TemplateDataMap) ~= "table" then
		error("Missing or invalid template_data_map in ordered_template_data")
	end
	local SplitDottedPathModuleResult = if EntryMapPath and EntryMapPath ~= "" then SplitDottedPathModule(EntryMapPath) else nil
	local Kind = if EntryOrder then EntryOrder.kind else nil
	local SplitDottedPathModuleResult1 = if Kind and Kind.type == "binding_path" then SplitDottedPathModule(Kind.value) else nil
	
	return SignalsModule.createComputed(function(p10)
		-- upvalues: SplitDottedPathModuleResult1 (copy), SduiPropUtilsModule (upval), p7 (copy), Callback (copy), p8 (copy), Kind (copy), SplitDottedPathModuleResult (copy), TemplateDataMap (copy), FFlagSduiErrorPaths (upval), AddSduiErrorContextFieldsModule (upval), SduiLoggerModule (upval), SduiErrorsModule (upval), SignalsModule (upval), BuildInputsForNestedComponentModule (upval), BuildConfigForComponentFunction (upval), p9 (copy), SduiParseHelpersModule (upval)
		local Success, Result = pcall(function()
			-- upvalues: SplitDottedPathModuleResult1 (upval), SduiPropUtilsModule (upval), p10 (copy), p7 (upval), Callback (upval), p8 (upval), Kind (upval), SplitDottedPathModuleResult (upval), TemplateDataMap (upval), FFlagSduiErrorPaths (upval), AddSduiErrorContextFieldsModule (upval), SduiLoggerModule (upval), SduiErrorsModule (upval), SignalsModule (upval), BuildInputsForNestedComponentModule (upval), BuildConfigForComponentFunction (upval), p9 (upval), SduiParseHelpersModule (upval)
			local Items = nil
			
			if SplitDottedPathModuleResult1 then
				Items = SduiPropUtilsModule.resolveBindingPathValue(p10, SplitDottedPathModuleResult1, p7, Callback, nil, nil, p8)
			elseif Kind and Kind.type == "literal" then
				Items = Kind.value and Kind.value.items
			end
			if Items == nil then
				error("entry_order resolved to nil in ordered_template_data")
			end
			local ResolveBindingPathValueResult = if SplitDottedPathModuleResult then SduiPropUtilsModule.resolveBindingPathValue(p10, SplitDottedPathModuleResult, p7, Callback, nil, nil, p8) else nil
			local List = {}
			
			for _, Item in Items do
				local Identifier = if typeof(Item) == "table" then Item.identifier else Item
				
				if Identifier ~= nil and Identifier ~= "" then
					local TemplateData = TemplateDataMap[Identifier]
					local ResolveBindingPathValueResultEntry = if ResolveBindingPathValueResult then ResolveBindingPathValueResult[Identifier] else nil
					local InlineComponent = if TemplateData then TemplateData.inline_component else nil
					local RobloxComponent = if ResolveBindingPathValueResultEntry and ResolveBindingPathValueResultEntry.roblox_component and ResolveBindingPathValueResultEntry.roblox_component ~= "" then ResolveBindingPathValueResultEntry.roblox_component elseif TemplateData and TemplateData.roblox_component then TemplateData.roblox_component else nil
					
					if RobloxComponent == nil and InlineComponent == nil then
						local Data = {
							message = `No roblox_component or inline_component for identifier "{Identifier}" in ordered_template_data (not in template_data_map or feed entry)`,
							name = p8.debugName,
							componentType = p8.currentComponentType,
							parserName = p8.currentParserName
						}
						
						if FFlagSduiErrorPaths then
							AddSduiErrorContextFieldsModule(Data, p8.errorContext)
						end
						SduiLoggerModule.reportError(SduiErrorsModule.SduiErrorType.UnknownTemplateDataIdentifier, Data, p8.appPage)
					else
						local Success, Result = pcall(function()
							-- upvalues: SduiPropUtilsModule (upval), RobloxComponent (copy), InlineComponent (copy), p8 (upval), TemplateData (copy), SignalsModule (upval), Callback (upval), BuildInputsForNestedComponentModule (upval), p7 (upval), ResolveBindingPathValueResultEntry (copy), BuildConfigForComponentFunction (upval), p9 (upval), FFlagSduiErrorPaths (upval), Identifier (copy)
							local HasInlineComponent = InlineComponent ~= nil
							local Inputs = if TemplateData then TemplateData.inputs else nil
							
							return BuildConfigForComponentFunction(SduiPropUtilsModule.resolveTemplate(RobloxComponent, InlineComponent, p8), SignalsModule.createComputed(function(p11)
								-- upvalues: HasInlineComponent (copy), Callback (upval), Inputs (copy), BuildInputsForNestedComponentModule (upval), p7 (upval), p8 (upval), ResolveBindingPathValueResultEntry (upval)
								local Copy = nil
								if HasInlineComponent then
									Copy = table.clone(Callback(p11))
								else
									Copy = {}
									
									if Inputs then
										BuildInputsForNestedComponentModule(Callback, Inputs, p7, p11, Copy, p8)
									end
								end
								if ResolveBindingPathValueResultEntry then
									local Value = if ResolveBindingPathValueResultEntry.input_data and ResolveBindingPathValueResultEntry.input_data.kind and ResolveBindingPathValueResultEntry.input_data.kind.value then ResolveBindingPathValueResultEntry.input_data.kind.value else nil
									
									if typeof(Value) == "table" then
										for i, Value1 in Value do
											Copy[i] = Value1
										end
									end
								end
								return Copy
							end), p8, p9, nil, if HasInlineComponent then p7 else nil, nil, if FFlagSduiErrorPaths and not HasInlineComponent then RobloxComponent else nil, if FFlagSduiErrorPaths then Identifier else nil)
						end)
						
						if not Success then
							local Data = {
								message = `Failed to build ordered_template_data entry for identifier {Identifier}: {SduiParseHelpersModule.stringifyValue(Result)}`,
								name = p8.debugName,
								componentType = p8.currentComponentType,
								parserName = p8.currentParserName
							}
							
							if FFlagSduiErrorPaths then
								AddSduiErrorContextFieldsModule(Data, p8.errorContext)
							end
							SduiLoggerModule.reportError(SduiErrorsModule.SduiErrorType.FailedToParseProp, Data, p8.appPage)
						elseif Result and SduiPropUtilsModule.isComponentVisible(Result, p10) then
							table.insert(List, Result)
						end
					end
				end
			end
			return List
		end)
		
		if Success then
			return { data = Result }
		end
		local Data = {
			message = `Failed to build ordered_template_data component list: {SduiParseHelpersModule.stringifyValue(Result)}`,
			name = p8.debugName,
			componentType = p8.currentComponentType,
			parserName = p8.currentParserName
		}
		
		if FFlagSduiErrorPaths then
			AddSduiErrorContextFieldsModule(Data, p8.errorContext)
		end
		SduiLoggerModule.reportError(SduiErrorsModule.SduiErrorType.FailedToParseProp, Data, p8.appPage)
		
		return { data = {} }
	end), PropResultCategory.PropSignal
end

local function buildLazyNestedComponentListProp(p11, p12, p13, p14, p15, p16)
	-- upvalues: SduiPropUtilsModule (copy), buildItemList (copy), FFlagSduiErrorPaths (copy), PropResultCategory (copy), SignalsModule (copy), BuildInputsForNestedComponentModule (copy), SduiParseHelpersModule (copy), AddSduiErrorContextFieldsModule (copy), SduiLoggerModule (copy), SduiErrorsModule (copy), BuildConfigForComponentFunction (copy), buildOrderedTemplateDataList (copy), buildLazyNestedComponentListProp (copy), BuildComponentListModule (copy)
	local CurrentComponentType = p15.currentComponentType
	local CurrentParserName = p15.currentParserName
	
	if p11 == "array_map" then
		local ResolveTemplateFromDataResult = SduiPropUtilsModule.resolveTemplateFromData(p12, p15)
		local BindingPath = p12.binding_path
		
		if BindingPath == nil or BindingPath == "" then
			error(`No bindingPath specified for roblox_component {p12.roblox_component}`)
		end
		local HasInlineComponent = p12.inline_component ~= nil
		local v2 = nil
		
		return SduiPropUtilsModule.generateDynamicBindingPropValue(BindingPath, p13, p15, p14, function(p17, p18)
			-- upvalues: v2 (ref), buildItemList (upval), ResolveTemplateFromDataResult (copy), p12 (copy), p14 (copy), p15 (copy), p16 (copy), p13 (copy), HasInlineComponent (copy), FFlagSduiErrorPaths (upval)
			v2 = buildItemList(ResolveTemplateFromDataResult, p17, p12.inputs, p14, p15, p16, v2, p13, p18, HasInlineComponent, if FFlagSduiErrorPaths and not HasInlineComponent then p12.roblox_component else nil)
			
			return v2
		end), PropResultCategory.PropSignal
	elseif p11 == "item_list" then
		if typeof(p12) ~= "table" then
			error(`Missing or invalid templateDataList {typeof(p12)}`)
		end
		local Items = p12.items
		
		if typeof(Items) ~= "table" then
			error(`Missing or invalid templateDataList.items {typeof(p12)}`)
		end
		return SignalsModule.createComputed(function(p17)
			-- upvalues: Items (copy), SduiPropUtilsModule (upval), p15 (copy), p14 (copy), SignalsModule (upval), BuildInputsForNestedComponentModule (upval), p13 (copy), SduiParseHelpersModule (upval), CurrentComponentType (copy), CurrentParserName (copy), FFlagSduiErrorPaths (upval), AddSduiErrorContextFieldsModule (upval), SduiLoggerModule (upval), SduiErrorsModule (upval), BuildConfigForComponentFunction (upval), p16 (copy)
			local Success, Result = pcall(function()
				-- upvalues: Items (upval), SduiPropUtilsModule (upval), p15 (upval), p14 (upval), SignalsModule (upval), BuildInputsForNestedComponentModule (upval), p13 (upval), SduiParseHelpersModule (upval), CurrentComponentType (upval), CurrentParserName (upval), FFlagSduiErrorPaths (upval), AddSduiErrorContextFieldsModule (upval), SduiLoggerModule (upval), SduiErrorsModule (upval), BuildConfigForComponentFunction (upval), p16 (upval), p17 (copy)
				local List = {}
				
				for _, Item in Items do
					local HasInlineComponent = Item.inline_component ~= nil
					local Inputs = Item.inputs
					local ConfigForComponent = BuildConfigForComponentFunction(SduiPropUtilsModule.resolveTemplateFromData(Item, p15), if HasInlineComponent then p14 else SignalsModule.createComputed(function(p18)
						-- upvalues: Inputs (copy), BuildInputsForNestedComponentModule (upval), p14 (upval), p13 (upval), p15 (upval), SduiParseHelpersModule (upval), CurrentComponentType (upval), CurrentParserName (upval), FFlagSduiErrorPaths (upval), AddSduiErrorContextFieldsModule (upval), SduiLoggerModule (upval), SduiErrorsModule (upval)
						local T = {}
						
						if Inputs then
							local Success, Result = pcall(function()
								-- upvalues: BuildInputsForNestedComponentModule (upval), p14 (upval), Inputs (upval), p13 (upval), p18 (copy), T (copy), p15 (upval)
								BuildInputsForNestedComponentModule(p14, Inputs, p13, p18, T, p15)
							end)
							
							if not Success then
								local Data = {
									message = `Failed to build inputs for nested component in item_list: {SduiParseHelpersModule.stringifyValue(Result)}`,
									name = p15.debugName,
									componentType = CurrentComponentType,
									parserName = CurrentParserName
								}
								
								if FFlagSduiErrorPaths then
									AddSduiErrorContextFieldsModule(Data, p15.errorContext)
								end
								SduiLoggerModule.reportError(SduiErrorsModule.SduiErrorType.FailedToParseProp, Data, p15.appPage)
							end
						end
						return T
					end), p15, p16, nil, if HasInlineComponent then p13 else nil, nil, if FFlagSduiErrorPaths and not HasInlineComponent then Item.roblox_component else nil)
					
					if ConfigForComponent and SduiPropUtilsModule.isComponentVisible(ConfigForComponent, p17) then
						table.insert(List, ConfigForComponent)
					end
				end
				return List
			end)
			
			if Success then
				return { data = Result }
			end
			local Data = {
				message = `Failed to build item_list component list: {SduiParseHelpersModule.stringifyValue(Result)}`,
				name = p15.debugName,
				componentType = CurrentComponentType,
				parserName = CurrentParserName
			}
			
			if FFlagSduiErrorPaths then
				AddSduiErrorContextFieldsModule(Data, p15.errorContext)
			end
			SduiLoggerModule.reportError(SduiErrorsModule.SduiErrorType.FailedToParseProp, Data, p15.appPage)
			
			return { data = {} }
		end), PropResultCategory.PropSignal
	elseif p11 == "ordered_template_data" then
		return buildOrderedTemplateDataList(p12, p13, p14, p15, p16)
	elseif p11 == "conditional" then
		return SduiPropUtilsModule.generateConditionalPropValue(p12, p13, p15, p16, p14, buildLazyNestedComponentListProp), PropResultCategory.PropSignal
	elseif p11 == "component_list" then
		return BuildComponentListModule(p11, p12, p13, p14, p15, p16)
	else
		error(`Could not build prop. Unknown propDefinitionType: {p11}`)
	end
end

return buildLazyNestedComponentListProp