local SduiBuilder = script:FindFirstAncestor("SduiBuilder")
local SduiRegistrationModule = require(SduiBuilder.SduiRegistration)
local ProtoVariableMapperModule = require(SduiBuilder.ProtoVariableMapper)
local SplitDottedPathModule = require(SduiBuilder.splitDottedPath)
local CompilableDefaultPropsModule = require(SduiBuilder.PropBuilder.compilableDefaultProps)
local TokenLiteralModule = require(SduiBuilder.PropBuilder.tokenLiteral)
local IsArrayLikeModule = require(SduiBuilder.PropBuilder.isArrayLike)
local CompiledInputsModule = require(SduiBuilder.PropBuilder.compiledInputs)
local CompileComponentListModule = require(SduiBuilder.PropBuilder.compileComponentList)
local SduiBuilder1 = require(SduiBuilder.Parent.Host.createLogger)("SduiBuilder")
local Frozen = table.freeze({})
local Callback = nil
local config = {
	table = "TableProp",
	repeated = "ArrayOfMenuItemProp",
	action = "ActionProp",
	container = "ContainerProp",
	component = "NestedComponentProp",
	lazyComponent = "LazyNestedComponentProp",
	list = "NestedComponentListProp",
	lazyList = "LazyNestedComponentListProp"
}
local Frozen1 = table.freeze({})
local Frozen2 = table.freeze({ always = true })
local Frozen3 = table.freeze({})

local function deepFreeze(Tbl)
	-- upvalues: deepFreeze (copy)
	if type(Tbl) == "table" and not table.isfrozen(Tbl) then
		for _, value in Tbl do
			deepFreeze(value)
		end
		table.freeze(Tbl)
	end
	return Tbl
end

local function resolveDefinition(Definition, p1, p2, MapPropNameResult, p3)
	local Definition1 = Definition
	local PropBuilder = nil
	while Definition1.oneof_prop and Definition1.oneof_prop.value do
		if Definition1.prop_builder ~= nil then
			PropBuilder = Definition1.prop_builder
		end
		Definition1 = Definition1.oneof_prop.value
	end
	if typeof(Definition1) == "table" and Definition1.descriptor ~= nil and Definition1.kind ~= nil and Definition1.kind.type ~= nil and Definition1.kind.value ~= nil then
		local HasPropBuilder = PropBuilder ~= nil
		local GetPropBuilderOverrideFunction = p1.getPropBuilderOverride
		local PropBuilderOverride = if HasPropBuilder or not p3 or GetPropBuilderOverrideFunction == nil or type(MapPropNameResult) ~= "string" then nil else GetPropBuilderOverrideFunction(p2, MapPropNameResult)
		
		return Definition1, if HasPropBuilder then PropBuilder elseif PropBuilderOverride == nil then Definition1.descriptor.name else PropBuilderOverride, HasPropBuilder
	else
		return nil, nil, nil
	end
end

local function _(p4, p5, p6)
	-- upvalues: CompilableDefaultPropsModule (copy)
	if CompilableDefaultPropsModule.builders[p4] == nil then
		return nil, nil
	end
	local PropBuilder = p6.getPropBuilder(p4, p5)
	
	if PropBuilder == nil then
		return nil, nil
	else
		return CompilableDefaultPropsModule.parserOf[PropBuilder], PropBuilder
	end
end

local function failureOf(MapPropNameResult, Definition, Message)
	return table.freeze({
		propName = MapPropNameResult,
		parserName = Definition.descriptor.name,
		definition = Definition,
		message = tostring(Message)
	})
end

local function nestedBuildersOf(p4)
	-- upvalues: config (copy)
	local PropBuilders = {}
	
	for i, value in config do
		PropBuilders[i] = p4.getPropBuilder(value)
	end
	return PropBuilders
end

local function compileLazyList(p5, p6, p7, p8)
	-- upvalues: CompileComponentListModule (copy), CompiledInputsModule (copy)
	if p5 == "component_list" then
		return table.freeze({
			componentList = CompileComponentListModule.compile(if type(p6) == "table" then p6 else nil, p7, p8)
		})
	end
	if p5 == "array_map" then
		return if p6.inputs == nil then nil else table.freeze({ inputs = CompiledInputsModule.compile(p6.inputs) })
	end
	if p5 == "item_list" then
		local Items = p6.items
		
		if type(Items) ~= "table" then
			return nil
		end
		local CompileResults = {}
		
		for i, item in Items do
			if item.inline_component == nil and item.inputs ~= nil then
				CompileResults[i] = CompiledInputsModule.compile(item.inputs)
			end
		end
		local config = { itemInputs = table.freeze(CompileResults) }
		
		return if next(CompileResults) then table.freeze(config) else nil
	else
		if p5 ~= "ordered_template_data" then
			return nil
		end
		if type(p6.template_data_map) ~= "table" then
			return nil
		end
		local CompileResults = {}
		
		for i1, value in p6.template_data_map do
			if value.inputs ~= nil then
				CompileResults[i1] = CompiledInputsModule.compile(value.inputs)
			end
		end
		local config = { templateInputs = table.freeze(CompileResults) }
		
		return if next(CompileResults) then table.freeze(config) else nil
	end
end

local function compileNested(Table1, Type1, Path, p9, p10, p11, ParserName)
	-- upvalues: compileNested (copy), CompiledInputsModule (copy), compileLazyList (copy), Callback (ref)
	if type(Path) ~= "table" then
		return nil
	end
	if Type1 == "conditional" then
		local Options = Path.options
		
		if type(Options) ~= "table" then
			return nil
		end
		local Tbl = nil
		
		for _, option in Options do
			local Kind = if type(option) == "table" then option.kind else nil
			local CompileNestedResult = if Kind then compileNested(Table1, Kind.type, Kind.value, p9, p10, p11, ParserName) else nil
			
			if CompileNestedResult ~= nil then
				local Tbl1 = Tbl or {}
				Tbl = Tbl1
				Tbl1[option] = CompileNestedResult
			end
		end
		return if Tbl == nil then nil else table.freeze({ optionNested = table.freeze(Tbl) })
	else
		if Table1 == "component" then
			return if Type1 == "literal" and Path.inline_component == nil and Path.inputs ~= nil then table.freeze({ inputs = CompiledInputsModule.compile(Path.inputs) }) else nil
		end
		if Table1 == "lazyList" then
			return compileLazyList(Type1, Path, p11, ParserName)
		end
		local ActionParams = nil
		local v1: string? = nil
		
		if Table1 == "table" and Type1 == "literal" then
			ActionParams = Path
			v1 = "table"
		elseif Table1 == "repeated" and Type1 == "literal" then
			ActionParams = Path.array
			v1 = "table"
		elseif Table1 == "repeated" and Type1 == "array_map" then
			ActionParams = Path.field_map
			v1 = "fieldMap"
		else
			if Table1 ~= "action" or Type1 ~= "value" then
				return nil
			end
			local Kind = Path.kind
			local Value = Kind and Kind.value
			ActionParams = if type(Value) == "table" then Value.action_params else nil
			v1 = "actionParameters"
			
			if type(ActionParams) ~= "table" or next(ActionParams) == nil then
				return nil
			end
		end
		return if type(ActionParams) == "table" then table.freeze({ [v1] = Callback(ActionParams, p10, p11, p9) }) else nil
	end
end

local _ = function(List): boolean
	for _, value in List do
		if value.kind == "token" then
			return true
		end
	end
	return false
end

local _ = function(List)
	local Tbl = {}
	
	for i in List do
		Tbl[i] = true
	end
	return table.freeze(Tbl)
end

Callback = function(ActionParams, p12, ComponentType, p13, Enabled)
	-- upvalues: ProtoVariableMapperModule (copy), resolveDefinition (copy), CompilableDefaultPropsModule (copy), Frozen (copy), failureOf (copy), TokenLiteralModule (copy), deepFreeze (copy), SplitDottedPathModule (copy), SduiBuilder1 (copy), compileNested (copy), IsArrayLikeModule (copy), Callback (ref), Frozen1 (copy)
	local Tbl5 = {}
	local Flag = false
	local Tbl1 = nil
	local Tbl = nil
	local Tbl2 = nil
	local Tbl3 = nil
	local LastParserName = nil
	local Tbl4 = nil
	
	for i, actionParam in ActionParams do
		local MapPropNameResult = ProtoVariableMapperModule.mapPropName(i)
		local ResolveDefinitionResult, ResolveDefinitionResult2, ResolveDefinitionResult3 = resolveDefinition(actionParam, p12, ComponentType, MapPropNameResult, Enabled ~= false)
		local Callback1 = nil
		local Builder = nil
		
		if ResolveDefinitionResult ~= nil and ResolveDefinitionResult2 ~= nil and actionParam.descriptor ~= nil then
			local ParserOfEntry = nil
			local v2 = nil
			if CompilableDefaultPropsModule.builders[ResolveDefinitionResult2] == nil then
				ParserOfEntry = nil
				v2 = nil
			else
				local PropBuilder = p12.getPropBuilder(ResolveDefinitionResult2, ResolveDefinitionResult3)
				
				if PropBuilder == nil then
					ParserOfEntry = nil
					v2 = nil
				else
					ParserOfEntry = CompilableDefaultPropsModule.parserOf[PropBuilder]
					v2 = PropBuilder
				end
			end
			Callback1 = ParserOfEntry
			Builder = v2
		end
		local TokenLiteralOfEntry = if Builder == nil then nil else CompilableDefaultPropsModule.tokenLiteralOf[Builder]
		local IsBuilderMatch: boolean = Builder ~= nil and Builder == CompilableDefaultPropsModule.stringBuilder
		local Type1 = ResolveDefinitionResult and ResolveDefinitionResult.kind.type
		local Value = ResolveDefinitionResult and ResolveDefinitionResult.kind.value
		local Flag1 = false
		
		local function _(Kind, Tbl2)
			-- upvalues: Flag1 (ref), MapPropNameResult (copy), Callback1 (ref), ResolveDefinitionResult2 (copy), actionParam (copy), Frozen (upval), Tbl (ref), Tbl1 (ref)
			Flag1 = true
			Tbl2.kind = Kind
			Tbl2.propName = MapPropNameResult
			Tbl2.parser = if Callback1 then Callback1 else nil
			Tbl2.parserName = ResolveDefinitionResult2
			Tbl2.definition = actionParam
			Tbl2.segments = Tbl2.segments or Frozen
			Tbl2.path = Tbl2.path or ""
			local Frozen1 = table.freeze(Tbl2)
			
			if Kind == "translation" or Kind == "token-literal" then
				local Tbl3 = Tbl or {}
				Tbl = Tbl3
				table.insert(Tbl3, Frozen1)
				
				return
			else
				local Tbl1_1 = Tbl1 or {}
				Tbl1 = Tbl1_1
				Tbl1_1[MapPropNameResult] = Frozen1
			end
		end
		
		local _ = function(p14)
			-- upvalues: Flag1 (ref), Tbl3 (ref), failureOf (upval), MapPropNameResult (copy), actionParam (copy)
			Flag1 = true
			local Tbl3_1 = Tbl3 or {}
			Tbl3 = Tbl3_1
			table.insert(Tbl3_1, failureOf(MapPropNameResult, actionParam, p14))
		end
		
		if Callback1 == nil or Type1 ~= "literal" or TokenLiteralOfEntry == nil then
			if Callback1 == nil or Type1 ~= "literal" then
				if Callback1 == nil or Type1 ~= "binding_path" or type(Value) ~= "string" then
					if Callback1 == nil or Type1 ~= "token" or type(Value) ~= "string" then
						if Callback1 == nil or not IsBuilderMatch or Type1 ~= "translation" then
							if Callback1 == nil or not IsBuilderMatch or Type1 ~= "format" then
								if Callback1 ~= nil and Type1 == "conditional" and type(Value) == "table" and type(Value.options) == "table" then
									Flag1 = true
									local config = {
										options = Value.options,
										builder = Builder,
										kind = "conditional",
										propName = MapPropNameResult,
										parser = Callback1 or nil,
										parserName = ResolveDefinitionResult2,
										definition = actionParam
									}
									config.segments = config.segments or Frozen
									config.path = config.path or ""
									local Tbl1_4 = Tbl1 or {}
									Tbl1 = Tbl1_4
									Tbl1_4[MapPropNameResult] = table.freeze(config)
								end
							elseif type(Value) == "table" then
								local List5 = {}
								local List6 = {}
								local Args = Value.args
								local Args1 = if type(Args) == "table" then Args else {}
								for Name, value1 in Args1 do
									local Kind = value1.kind
									
									if Kind.type == "literal" then
										table.insert(List5, table.freeze({
											name = Name,
											value = Kind.value,
											formatter = value1.formatter
										}))
									elseif Kind.type == "binding_path" then
										table.insert(List6, table.freeze({
											name = Name,
											path = Kind.value,
											segments = SplitDottedPathModule(Kind.value),
											formatter = value1.formatter
										}))
									else
										SduiBuilder1.warning(`Unrecognized argType in buildFormatString {Kind.type}`)
									end
								end
								Flag1 = true
								local config = {
									format = Value,
									formatLiterals = table.freeze(List5),
									formatBindings = table.freeze(List6),
									kind = "format",
									propName = MapPropNameResult,
									parser = Callback1 or nil,
									parserName = ResolveDefinitionResult2,
									definition = actionParam
								}
								config.segments = config.segments or Frozen
								config.path = config.path or ""
								local Tbl1_3 = Tbl1 or {}
								Tbl1 = Tbl1_3
								Tbl1_3[MapPropNameResult] = table.freeze(config)
							else
								Flag1 = true
								local List4 = Tbl3 or {}
								Tbl3 = List4
								table.insert(List4, failureOf(MapPropNameResult, actionParam, `Unexpected type for stringFormat {typeof(Value)}`))
							end
						else
							Flag1 = true
							local config = {
								translation = Value,
								kind = "translation",
								propName = MapPropNameResult,
								parser = Callback1 or nil,
								parserName = ResolveDefinitionResult2,
								definition = actionParam
							}
							config.segments = config.segments or Frozen
							config.path = config.path or ""
							local List = Tbl or {}
							Tbl = List
							table.insert(List, (table.freeze(config)))
						end
					else
						local SplitDottedPathModuleResult = SplitDottedPathModule(Value)
						Flag1 = true
						local config = {
							segments = SplitDottedPathModuleResult,
							path = Value,
							kind = "token",
							propName = MapPropNameResult,
							parser = Callback1 or nil,
							parserName = ResolveDefinitionResult2,
							definition = actionParam
						}
						config.segments = config.segments or Frozen
						config.path = config.path or ""
						local Tbl1_2 = Tbl1 or {}
						Tbl1 = Tbl1_2
						Tbl1_2[MapPropNameResult] = table.freeze(config)
					end
				else
					local SplitDottedPathModuleResult = SplitDottedPathModule(Value)
					Flag1 = true
					local config = {
						segments = SplitDottedPathModuleResult,
						path = Value,
						kind = "binding_path",
						propName = MapPropNameResult,
						parser = Callback1 or nil,
						parserName = ResolveDefinitionResult2,
						definition = actionParam
					}
					config.segments = config.segments or Frozen
					config.path = config.path or ""
					local Tbl1_1 = Tbl1 or {}
					Tbl1 = Tbl1_1
					Tbl1_1[MapPropNameResult] = table.freeze(config)
				end
			else
				Flag1 = true
				local Success1, Result1 = pcall(function()
					-- upvalues: Callback1 (ref), Value (copy)
					return if Callback1 then Callback1(Value) else Value
				end)
				
				if Success1 then
					local DeepFreezeResult = deepFreeze(Result1)
					
					if DeepFreezeResult ~= nil then
						Tbl5[MapPropNameResult] = DeepFreezeResult
						Flag = true
					end
				else
					Flag1 = true
					local List3 = Tbl3 or {}
					Tbl3 = List3
					table.insert(List3, failureOf(MapPropNameResult, actionParam, Result1))
				end
			end
		else
			local Success, Result = pcall(TokenLiteralModule.parse, TokenLiteralOfEntry.shape, TokenLiteralOfEntry.scaled, Value)
			
			if Success then
				Flag1 = true
				local config = {
					tokenLiteral = Result,
					kind = "token-literal",
					propName = MapPropNameResult,
					parser = Callback1 or nil,
					parserName = ResolveDefinitionResult2,
					definition = actionParam
				}
				config.segments = config.segments or Frozen
				config.path = config.path or ""
				local List1 = Tbl or {}
				Tbl = List1
				table.insert(List1, (table.freeze(config)))
			else
				Flag1 = true
				local List2 = Tbl3 or {}
				Tbl3 = List2
				table.insert(List2, failureOf(MapPropNameResult, actionParam, Result))
			end
		end
		if Flag1 then
			LastParserName = ResolveDefinitionResult2
		else
			local NoResolveDefinitionResult: boolean = ResolveDefinitionResult == nil or ResolveDefinitionResult2 == nil or type(Type1) ~= "string"
			local CompileNestedResult = nil
			
			if not NoResolveDefinitionResult then
				local PropBuilder = p12.getPropBuilder(ResolveDefinitionResult2, ResolveDefinitionResult3)
				local Table1 = if PropBuilder == nil then nil elseif PropBuilder == p13.table then "table" elseif PropBuilder == p13.repeated or PropBuilder == p12.getPropBuilder("ArrayOfNumericAvatarProp") then "repeated" elseif PropBuilder == p13.action then "action" elseif PropBuilder == p13.component or PropBuilder == p13.lazyComponent then "component" elseif PropBuilder == p13.list or PropBuilder == p13.lazyList then "lazyList" else nil
				CompileNestedResult = if Table1 then compileNested(Table1, Type1, Value, p13, p12, ComponentType, ResolveDefinitionResult2) else nil
				NoResolveDefinitionResult = CompileNestedResult == nil
			end
			if not NoResolveDefinitionResult then
				local Tbl4_1 = Tbl4 or {}
				Tbl4 = Tbl4_1
				Tbl4_1[MapPropNameResult] = CompileNestedResult
			end
			if ResolveDefinitionResult == nil and type(actionParam) == "table" and p13.container ~= nil then
				local Frozen3 = nil
				if actionParam.descriptor == nil and (actionParam.oneof_prop == nil and next(actionParam) ~= nil) then
					if IsArrayLikeModule(actionParam) then
						local config = { array = actionParam }
						
						if type(config) == "table" then
							local Array = config.array
							local v3 = "table"
							Frozen3 = if type(Array) == "table" then table.freeze({ [v3] = Callback(Array, p12, ComponentType, p13) }) else nil
						else
							Frozen3 = nil
						end
					elseif type(actionParam) == "table" then
						local v4 = "table"
						Frozen3 = if type(actionParam) == "table" then table.freeze({ [v4] = Callback(actionParam, p12, ComponentType, p13) }) else nil
					else
						Frozen3 = nil
					end
				else
					Frozen3 = nil
				end
				if Frozen3 ~= nil then
					local Tbl4_2 = Tbl4 or {}
					Tbl4 = Tbl4_2
					Tbl4_2[MapPropNameResult] = Frozen3
				end
			end
			local Definitions = nil
			if Tbl2 then
				Definitions = Tbl2
			else
				Definitions = {}
				Tbl2 = Definitions
			end
			Definitions[i] = actionParam
		end
	end
	local FreezeFunction = table.freeze
	local config = {
		literals = if Flag then table.freeze(Tbl5) else Frozen1,
		descriptors = if Tbl1 then table.freeze(Tbl1) else nil
	}
	local Frozen2 = nil
	
	if Tbl1 then
		local Tbl6 = {}
		
		for i1 in Tbl1 do
			Tbl6[i1] = true
		end
		Frozen2 = table.freeze(Tbl6)
	else
		Frozen2 = nil
	end
	config.names = Frozen2
	local ReadsTokens = nil
	
	if Tbl1 then
		ReadsTokens = false
		
		for _, value in Tbl1 do
			if value.kind == "token" then
				ReadsTokens = true
				break
			end
		end
	else
		ReadsTokens = nil
	end
	config.readsTokens = ReadsTokens
	config.instanceValues = if Tbl then table.freeze(Tbl) else nil
	config.pending = if Tbl2 then table.freeze(Tbl2) else nil
	config.failures = if Tbl3 then table.freeze(Tbl3) else nil
	config.lastParserName = LastParserName
	config.nested = if Tbl4 then table.freeze(Tbl4) else nil
	
	return FreezeFunction(config)
end

local IsComponentFiltered = ProtoVariableMapperModule.mapPropName("is_component_filtered")

local function compilePlaceholder(p14, p15, ComponentType, p16)
	-- upvalues: Frozen2 (copy), ProtoVariableMapperModule (copy), Frozen3 (copy), Callback (ref)
	local GetPlaceholderRuleFunction = p15.getPlaceholderRule
	local PlaceholderRule = if GetPlaceholderRuleFunction then GetPlaceholderRuleFunction(ComponentType) else nil
	
	if PlaceholderRule == nil then
		return nil
	end
	if PlaceholderRule == true then
		return Frozen2
	end
	local v5 = nil
	local v6 = nil
	local Props = p14.props or {}
	for i, prop in Props do
		if ProtoVariableMapperModule.mapPropName(i) == PlaceholderRule.placeholderProp then
			v5 = i
			v6 = prop
		end
	end
	return if v6 == nil then Frozen3 else table.freeze({
		placeholderProp = Callback({ [v5] = v6 }, p15, ComponentType, p16),
		placeholderPropName = PlaceholderRule.placeholderProp
	})
end

local _ = function(p17): boolean
	return p17 ~= nil and (p17.descriptors ~= nil or p17.pending ~= nil)
end

return {
	compileTemplate = function(p17, p18)
		-- upvalues: ProtoVariableMapperModule (copy), SduiRegistrationModule (copy), nestedBuildersOf (copy), Callback (ref), IsComponentFiltered (copy), compilePlaceholder (copy)
		local Value = p17.kind.value
		local MapUiComponentTypeToLuaResult = nil
		
		if Value.experimental_type then
			local ComponentTypesByNameEntry = ProtoVariableMapperModule.componentTypesByName[Value.experimental_type]
			
			if ComponentTypesByNameEntry == nil then
				ComponentTypesByNameEntry = SduiRegistrationModule.getLocalType("components", Value.experimental_type)
			end
			MapUiComponentTypeToLuaResult = ComponentTypesByNameEntry
		else
			local ComponentType = Value.shared and Value.shared.component_type
			
			if ComponentType then
				MapUiComponentTypeToLuaResult = ProtoVariableMapperModule.mapUiComponentTypeToLua(ComponentType)
			end
		end
		local ComponentType1 = MapUiComponentTypeToLuaResult
		
		if MapUiComponentTypeToLuaResult == nil then
			local Shared = Value.shared
			
			return (table.freeze({
				componentTypeFailure = "Could not determine ui component type",
				readsInputData = Value.props ~= nil or Shared ~= nil and (Shared.data ~= nil or Shared.is_component_filtered ~= nil)
			}))
		end
		local NestedBuildersOfResult = nestedBuildersOf(p18)
		local Shared = Value.shared
		local Data = Shared and Shared.data
		
		if Data ~= nil and next(Data) == nil then
			Data = nil
		end
		local CallbackResult = if Value.props then Callback(Value.props, p18, ComponentType1, NestedBuildersOfResult) else nil
		local CallbackResult1 = if Shared and Shared.analytics_data then Callback(Shared.analytics_data, p18, ComponentType1, NestedBuildersOfResult) else nil
		local IsComponentFiltered1 = Shared and Shared.is_component_filtered
		local CallbackResult2 = if IsComponentFiltered1 then Callback({ [IsComponentFiltered] = IsComponentFiltered1 }, p18, ComponentType1, NestedBuildersOfResult, false) else nil
		
		return (table.freeze({
			componentType = ComponentType1,
			hydrationDataSpecification = Data,
			props = CallbackResult,
			analytics = CallbackResult1,
			componentFilter = CallbackResult2,
			placeholder = compilePlaceholder(Value, p18, ComponentType1, NestedBuildersOfResult),
			readsInputData = Data ~= nil or ((if Shared == nil then CallbackResult ~= nil and (CallbackResult.descriptors ~= nil or CallbackResult.pending ~= nil) else Shared.is_component_filtered ~= nil or CallbackResult ~= nil and (CallbackResult.descriptors ~= nil or CallbackResult.pending ~= nil)) or CallbackResult1 ~= nil and (CallbackResult1.descriptors ~= nil or CallbackResult1.pending ~= nil)),
			hasBindings = if CallbackResult == nil then CallbackResult2 ~= nil else CallbackResult.descriptors ~= nil or CallbackResult2 ~= nil
		}))
	end,
	resolveComponentType = function(p17)
		-- upvalues: ProtoVariableMapperModule (copy), SduiRegistrationModule (copy)
		local MapUiComponentTypeToLuaResult = nil
		
		if p17.experimental_type then
			local ComponentTypesByNameEntry = ProtoVariableMapperModule.componentTypesByName[p17.experimental_type]
			
			if ComponentTypesByNameEntry == nil then
				ComponentTypesByNameEntry = SduiRegistrationModule.getLocalType("components", p17.experimental_type)
			end
			MapUiComponentTypeToLuaResult = ComponentTypesByNameEntry
		else
			local ComponentType = p17.shared and p17.shared.component_type
			
			if ComponentType then
				MapUiComponentTypeToLuaResult = ProtoVariableMapperModule.mapUiComponentTypeToLua(ComponentType)
			end
		end
		return MapUiComponentTypeToLuaResult, MapUiComponentTypeToLuaResult == nil
	end,
	filterKey = IsComponentFiltered
}