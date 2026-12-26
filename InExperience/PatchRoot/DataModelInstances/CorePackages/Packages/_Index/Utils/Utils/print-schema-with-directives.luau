-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 14.7ms ]]

local Parent = script.Parent.Parent
local LuauPolyfillModule = require(Parent.LuauPolyfill)
local Array = LuauPolyfillModule.Array
local Boolean = LuauPolyfillModule.Boolean
local Error1 = LuauPolyfillModule.Error
local Map = LuauPolyfillModule.Map
local Object = LuauPolyfillModule.Object
local Module = {}
local GraphQLModule = require(Parent.GraphQL)
local PrintFunction = GraphQLModule.print
local Kind = GraphQLModule.Kind
local IsSpecifiedScalarTypeFunction = GraphQLModule.isSpecifiedScalarType
local IsIntrospectionTypeFunction = GraphQLModule.isIntrospectionType
local IsSpecifiedDirectiveFunction = GraphQLModule.isSpecifiedDirective
local AstFromValueFunction = GraphQLModule.astFromValue
local GraphQLDeprecatedDirective = GraphQLModule.GraphQLDeprecatedDirective
local IsObjectTypeFunction = GraphQLModule.isObjectType
local IsInterfaceTypeFunction = GraphQLModule.isInterfaceType
local IsUnionTypeFunction = GraphQLModule.isUnionType
local IsInputObjectTypeFunction = GraphQLModule.isInputObjectType
local IsEnumTypeFunction = GraphQLModule.isEnumType
local IsScalarTypeFunction = GraphQLModule.isScalarType
local _ = require(script.Parent.types)
local AstFromTypeFunction = require(script.Parent.astFromType).astFromType
local GetDirectivesInExtensionsFunction = require(script.Parent["get-directives"]).getDirectivesInExtensions
local AstFromValueUntypedFunction = require(script.Parent.astFromValueUntyped).astFromValueUntyped
local IsSome = require(script.Parent.helpers).isSome
local GetRootTypeMapFunction = require(script.Parent.rootTypes).getRootTypeMap
local Callback = nil
local Callback2 = nil
local Callback15 = nil
local Callback8 = nil
local Callback1 = nil
local Callback10 = nil
local Callback14 = nil
local Callback11 = nil
local Callback3 = nil
local Callback4 = nil
local Callback5 = nil
local Callback6 = nil
local Callback7 = nil
local Callback9 = nil
local Callback12 = nil
local Callback13 = nil
local Null = GraphQLModule.NULL

local function getDocumentNodeFromSchema(p1, p2)
	-- upvalues: Callback (ref), Boolean (copy), IsSpecifiedDirectiveFunction (copy), Callback2 (ref), IsSpecifiedScalarTypeFunction (copy), IsIntrospectionTypeFunction (copy), IsObjectTypeFunction (copy), Callback1 (ref), IsInterfaceTypeFunction (copy), Callback3 (ref), IsUnionTypeFunction (copy), Callback4 (ref), IsInputObjectTypeFunction (copy), Callback5 (ref), IsEnumTypeFunction (copy), Callback6 (ref), IsScalarTypeFunction (copy), Callback7 (ref), Error1 (copy), Kind (copy)
	local PathToDirectivesInExtensions = (if p2 == nil then {} else p2).pathToDirectivesInExtensions
	local TypeMap = p1:getTypeMap()
	local CallbackResult = Callback(p1, PathToDirectivesInExtensions)
	local T = if CallbackResult == nil then {} else { CallbackResult }
	
	for _, Directive in p1:getDirectives() do
		if not Boolean.toJSBoolean(IsSpecifiedDirectiveFunction(Directive)) then
			table.insert(T, Callback2(Directive, p1, PathToDirectivesInExtensions))
		end
	end
	for _, Value in TypeMap do
		local GetResult = TypeMap:get(Value[1])
		local IsSpecifiedScalarType = IsSpecifiedScalarTypeFunction(GetResult)
		local IsIntrospectionType = IsIntrospectionTypeFunction(GetResult)
		
		if not IsSpecifiedScalarType and not IsIntrospectionType then
			if Boolean.toJSBoolean(IsObjectTypeFunction(GetResult)) then
				table.insert(T, Callback1(GetResult, p1, PathToDirectivesInExtensions))
			elseif Boolean.toJSBoolean(IsInterfaceTypeFunction(GetResult)) then
				table.insert(T, Callback3(GetResult, p1, PathToDirectivesInExtensions))
			elseif Boolean.toJSBoolean(IsUnionTypeFunction(GetResult)) then
				table.insert(T, Callback4(GetResult, p1, PathToDirectivesInExtensions))
			elseif Boolean.toJSBoolean(IsInputObjectTypeFunction(GetResult)) then
				table.insert(T, Callback5(GetResult, p1, PathToDirectivesInExtensions))
			elseif Boolean.toJSBoolean(IsEnumTypeFunction(GetResult)) then
				table.insert(T, Callback6(GetResult, p1, PathToDirectivesInExtensions))
			elseif Boolean.toJSBoolean(IsScalarTypeFunction(GetResult)) then
				table.insert(T, Callback7(GetResult, p1, PathToDirectivesInExtensions))
			else
				error(Error1.new(("Unknown type %s."):format((tostring(GetResult)))))
			end
		end
	end
	return { kind = Kind.DOCUMENT, definitions = T }
end

Module.getDocumentNodeFromSchema = getDocumentNodeFromSchema

function Module.printSchemaWithDirectives(p3, p4)
	-- upvalues: getDocumentNodeFromSchema (copy), PrintFunction (copy)
	return PrintFunction((getDocumentNodeFromSchema(p3, if p4 == nil then {} else p4)))
end

Callback = function(p3, PathToDirectivesInExtensions)
	-- upvalues: Map (copy), Object (copy), Boolean (copy), GetRootTypeMapFunction (copy), AstFromTypeFunction (copy), Kind (copy), Array (copy), IsSome (copy), Callback8 (ref)
	local NewMap = Map.new({
		{ "query", Object.None },
		{ "mutation", Object.None },
		{ "subscription", Object.None }
	})
	local List = {}
	
	if p3.astNode ~= nil then
		table.insert(List, p3.astNode)
	end
	if p3.extensionASTNodes ~= nil then
		for _, ExtensionASTNode in p3.extensionASTNodes do
			table.insert(List, ExtensionASTNode)
		end
	end
	for _, Value in List do
		if Boolean.toJSBoolean(Value.operationTypes) then
			for _, OperationType in Value.operationTypes do
				NewMap:set(OperationType.operation, OperationType)
			end
		end
	end
	local RootTypeMap = GetRootTypeMapFunction(p3)
	
	for _, Value in NewMap do
		local Unpacked, Unpacked2 = table.unpack(Value, 1, 2)
		local GetResult = RootTypeMap:get(Unpacked)
		
		if GetResult ~= nil then
			local AstFromTypeResult = AstFromTypeFunction(GetResult)
			
			if Unpacked2 == nil or Unpacked2 == Object.None then
				NewMap:set(Unpacked, {
					kind = Kind.OPERATION_TYPE_DEFINITION,
					operation = Unpacked,
					type = AstFromTypeResult
				})
			else
				Unpacked2.type = AstFromTypeResult
			end
		end
	end
	local FilterResult = Array.filter(Array.concat({}, NewMap:values()), IsSome)
	local CallbackResult = Callback8(p3, p3, PathToDirectivesInExtensions)
	
	if Boolean.toJSBoolean(#FilterResult) or Boolean.toJSBoolean(#CallbackResult) then
		local SchemaExtension = if FilterResult == nil then Kind.SCHEMA_EXTENSION else Kind.SCHEMA_DEFINITION
		local ToJSBooleanFunction = Boolean.toJSBoolean
		local Description = if typeof(p3.astNode) == "table" then p3.astNode.description else nil
		local HasDescription = if Description == nil then p3.description ~= nil else Description
		
		return {
			kind = SchemaExtension,
			operationTypes = FilterResult,
			directives = CallbackResult,
			description = if ToJSBooleanFunction(HasDescription) then { block = true, kind = Kind.STRING, value = p3.description } else nil
		}
	else
		return nil
	end
end

Module.astFromSchema = Callback

Callback2 = function(p4, p5, PathToDirectivesInExtensions)
	-- upvalues: Kind (copy), Boolean (copy), Array (copy), Callback9 (ref)
	local DirectiveDefinition = Kind.DIRECTIVE_DEFINITION
	local Description = if typeof(p4.astNode) == "table" then p4.astNode.description else nil
	local Data = if Description == nil then if Boolean.toJSBoolean(p4.description) then { kind = Kind.STRING, value = p4.description } else nil else Description
	local Name = { kind = Kind.NAME, value = p4.name }
	local MapResult = if typeof(p4.args) == "table" then Array.map(p4.args, function(p6)
		-- upvalues: Callback9 (upval), p5 (copy), PathToDirectivesInExtensions (copy)
		return Callback9(p6, p5, PathToDirectivesInExtensions)
	end) else nil
	local IsRepeatable = p4.isRepeatable
	local MapResult1 = if typeof(p4.locations) == "table" then Array.map(p4.locations, function(Value)
		-- upvalues: Kind (upval)
		return { kind = Kind.NAME, value = Value }
	end) else nil
	
	return {
		kind = DirectiveDefinition,
		description = Data,
		name = Name,
		arguments = MapResult,
		repeatable = IsRepeatable,
		locations = Boolean.toJSBoolean(MapResult1) and MapResult1 or {}
	}
end

Module.astFromDirective = Callback2

Callback8 = function(p4, p5, p6)
	-- upvalues: GetDirectivesInExtensionsFunction (copy), Array (copy), Object (copy), Callback10 (ref), Boolean (copy)
	local DirectivesInExtensions = GetDirectivesInExtensionsFunction(p4, p6)
	local ConcatResult = {}
	
	if p4.astNode ~= nil then
		table.insert(ConcatResult, p4.astNode)
	end
	if Array.indexOf(Object.keys(p4), "extensionASTNodes") ~= -1 and p4.extensionASTNodes ~= nil then
		ConcatResult = Array.concat(ConcatResult, p4.extensionASTNodes)
	end
	if DirectivesInExtensions ~= nil then
		return (Callback10(p5, DirectivesInExtensions))
	end
	local ConcatResult1 = {}
	
	for _, Value in ConcatResult do
		if Boolean.toJSBoolean(Value.directives) then
			ConcatResult1 = Array.concat(ConcatResult1, Value.directives)
		end
	end
	return ConcatResult1
end

Module.getDirectiveNodes = Callback8

local function getDeprecatableDirectiveNodes(p7, p8, p9)
	-- upvalues: GetDirectivesInExtensionsFunction (copy), Callback10 (ref), Array (copy), Callback11 (ref)
	local FilterResult = {}
	local FilterResultEntry = nil
	local DirectivesInExtensions = GetDirectivesInExtensionsFunction(p7, p9)
	local Directives = if DirectivesInExtensions == nil then if typeof(p7.astNode) == "table" then p7.astNode.directives else nil else Callback10(p8, DirectivesInExtensions)
	
	if Directives ~= nil then
		FilterResult = Array.filter(Directives, function(p10): boolean
			return p10.name.value ~= "deprecated"
		end)
		
		if p7.deprecationReason ~= nil then
			FilterResultEntry = if typeof(Array.filter(Directives, function(p10): boolean
				return p10.name.value == "deprecated"
			end)) == "table" then Array.filter(Directives, function(p10): boolean
				return p10.name.value == "deprecated"
			end)[1] else nil
		end
	end
	if p7.deprecationReason ~= nil and FilterResultEntry == nil then
		FilterResultEntry = Callback11(p7.deprecationReason)
	end
	return if FilterResultEntry == nil then FilterResult else Array.concat({ FilterResultEntry }, FilterResult)
end

Module.getDeprecatableDirectiveNodes = getDeprecatableDirectiveNodes

Callback9 = function(p7, p8, p9)
	-- upvalues: Kind (copy), Boolean (copy), AstFromTypeFunction (copy), AstFromValueFunction (copy), getDeprecatableDirectiveNodes (copy)
	local InputValueDefinition = Kind.INPUT_VALUE_DEFINITION
	local Description = if typeof(p7.astNode) == "table" then p7.astNode.description else nil
	
	return {
		kind = InputValueDefinition,
		description = if Description == nil then if Boolean.toJSBoolean(p7.description) then {
			block = true,
			kind = Kind.STRING,
			value = p7.description
		} else nil else Description,
		name = { kind = Kind.NAME, value = p7.name },
		type = AstFromTypeFunction(p7.type),
		defaultValue = if p7.defaultValue == nil then nil else AstFromValueFunction(p7.defaultValue, p7.type),
		directives = getDeprecatableDirectiveNodes(p7, p8, p9)
	}
end

Module.astFromArg = Callback9

Callback1 = function(GetResult, p7, PathToDirectivesInExtensions)
	-- upvalues: Kind (copy), Boolean (copy), Array (copy), Callback12 (ref), Object (copy), AstFromTypeFunction (copy), Callback8 (ref)
	local ObjectTypeDefinition = Kind.OBJECT_TYPE_DEFINITION
	local Description = if typeof(GetResult.astNode) == "table" then GetResult.astNode.description else nil
	
	return {
		kind = ObjectTypeDefinition,
		description = if Description == nil then if Boolean.toJSBoolean(GetResult.description) then {
			block = true,
			kind = Kind.STRING,
			value = GetResult.description
		} else nil else Description,
		name = { kind = Kind.NAME, value = GetResult.name },
		fields = Array.map(GetResult:getFields():values(), function(p8)
			-- upvalues: Callback12 (upval), p7 (copy), PathToDirectivesInExtensions (copy)
			return Callback12(p8, p7, PathToDirectivesInExtensions)
		end),
		interfaces = Array.map(Object.values(GetResult:getInterfaces()), function(p8)
			-- upvalues: AstFromTypeFunction (upval)
			return (AstFromTypeFunction(p8))
		end),
		directives = Callback8(GetResult, p7, PathToDirectivesInExtensions)
	}
end

Module.astFromObjectType = Callback1

Callback3 = function(GetResult, p7, PathToDirectivesInExtensions)
	-- upvalues: Kind (copy), Boolean (copy), Array (copy), Callback12 (ref), Callback8 (ref), Object (copy), AstFromTypeFunction (copy)
	local InterfaceTypeDefinition = Kind.INTERFACE_TYPE_DEFINITION
	local Description = if typeof(GetResult.astNode) == "table" then GetResult.astNode.description else nil
	local Data = {
		kind = InterfaceTypeDefinition,
		description = if Description == nil then if Boolean.toJSBoolean(GetResult.description) then {
			block = true,
			kind = Kind.STRING,
			value = GetResult.description
		} else nil else Description,
		name = { kind = Kind.NAME, value = GetResult.name },
		fields = Array.map(GetResult:getFields():values(), function(p8)
			-- upvalues: Callback12 (upval), p7 (copy), PathToDirectivesInExtensions (copy)
			return Callback12(p8, p7, PathToDirectivesInExtensions)
		end),
		directives = Callback8(GetResult, p7, PathToDirectivesInExtensions)
	}
	
	if GetResult.getInterfaces ~= nil then
		Data.interfaces = Array.map(Object.values(GetResult:getInterfaces()), function(p8)
			-- upvalues: AstFromTypeFunction (upval)
			return (AstFromTypeFunction(p8))
		end)
	end
	return Data
end

Module.astFromInterfaceType = Callback3

Callback4 = function(GetResult, p7, PathToDirectivesInExtensions)
	-- upvalues: Kind (copy), Boolean (copy), Callback8 (ref), Array (copy), AstFromTypeFunction (copy)
	local UnionTypeDefinition = Kind.UNION_TYPE_DEFINITION
	local Description = if typeof(GetResult.astNode) == "table" then GetResult.astNode.description else nil
	
	return {
		kind = UnionTypeDefinition,
		description = if Description == nil then if Boolean.toJSBoolean(GetResult.description) then {
			block = true,
			kind = Kind.STRING,
			value = GetResult.description
		} else nil else Description,
		name = { kind = Kind.NAME, value = GetResult.name },
		directives = Callback8(GetResult, p7, PathToDirectivesInExtensions),
		types = Array.map(GetResult:getTypes(), function(p8)
			-- upvalues: AstFromTypeFunction (upval)
			return (AstFromTypeFunction(p8))
		end)
	}
end

Module.astFromUnionType = Callback4

Callback5 = function(GetResult, p7, PathToDirectivesInExtensions)
	-- upvalues: Kind (copy), Boolean (copy), Array (copy), Callback13 (ref), Callback8 (ref)
	local InputObjectTypeDefinition = Kind.INPUT_OBJECT_TYPE_DEFINITION
	local Description = if typeof(GetResult.astNode) == "table" then GetResult.astNode.description else nil
	
	return {
		kind = InputObjectTypeDefinition,
		description = if Description == nil then if Boolean.toJSBoolean(GetResult.description) then {
			block = true,
			kind = Kind.STRING,
			value = GetResult.description
		} else nil else Description,
		name = { kind = Kind.NAME, value = GetResult.name },
		fields = Array.map(GetResult:getFields():values(), function(p8)
			-- upvalues: Callback13 (upval), p7 (copy), PathToDirectivesInExtensions (copy)
			return Callback13(p8, p7, PathToDirectivesInExtensions)
		end),
		directives = Callback8(GetResult, p7, PathToDirectivesInExtensions)
	}
end

Module.astFromInputObjectType = Callback5

Callback6 = function(GetResult, p7, PathToDirectivesInExtensions)
	-- upvalues: Kind (copy), Boolean (copy), Array (copy), Object (copy), Callback14 (ref), Callback8 (ref)
	local EnumTypeDefinition = Kind.ENUM_TYPE_DEFINITION
	local Description = if typeof(GetResult.astNode) == "table" then GetResult.astNode.description else nil
	
	return {
		kind = EnumTypeDefinition,
		description = if Description == nil then if Boolean.toJSBoolean(GetResult.description) then {
			block = true,
			kind = Kind.STRING,
			value = GetResult.description
		} else nil else Description,
		name = { kind = Kind.NAME, value = GetResult.name },
		values = Array.map(Object.values(GetResult:getValues()), function(p8)
			-- upvalues: Callback14 (upval), p7 (copy), PathToDirectivesInExtensions (copy)
			return Callback14(p8, p7, PathToDirectivesInExtensions)
		end),
		directives = Callback8(GetResult, p7, PathToDirectivesInExtensions)
	}
end

Module.astFromEnumType = Callback6

Callback7 = function(GetResult, p7, PathToDirectivesInExtensions)
	-- upvalues: GetDirectivesInExtensionsFunction (copy), Boolean (copy), Callback10 (ref), Array (copy), Callback15 (ref), Kind (copy)
	local DirectivesInExtensions = GetDirectivesInExtensionsFunction(GetResult, PathToDirectivesInExtensions)
	local CallbackResult = if Boolean.toJSBoolean(DirectivesInExtensions) then Callback10(p7, DirectivesInExtensions) else (if typeof(GetResult.astNode) == "table" then GetResult.astNode.directives else nil) or {}
	local SpecifiedByUrl = Boolean.toJSBoolean(GetResult.specifiedByUrl) and GetResult.specifiedByUrl or GetResult.specifiedByURL
	
	if Boolean.toJSBoolean(if Boolean.toJSBoolean(SpecifiedByUrl) then not Boolean.toJSBoolean(Array.some(CallbackResult, function(p8): boolean
		return p8.name.value == "specifiedBy"
	end)) else SpecifiedByUrl) then
		table.insert(CallbackResult, Callback15("specifiedBy", { url = SpecifiedByUrl }))
	end
	local ScalarTypeDefinition = Kind.SCALAR_TYPE_DEFINITION
	local Description = if typeof(GetResult.astNode) == "table" then GetResult.astNode.description else nil
	
	return {
		kind = ScalarTypeDefinition,
		description = if Description == nil then if Boolean.toJSBoolean(GetResult.description) then {
			block = true,
			kind = Kind.STRING,
			value = GetResult.description
		} else nil else Description,
		name = { kind = Kind.NAME, value = GetResult.name },
		directives = CallbackResult
	}
end

Module.astFromScalarType = Callback7

Callback12 = function(p7, p8, p9)
	-- upvalues: Kind (copy), Boolean (copy), Array (copy), Callback9 (ref), AstFromTypeFunction (copy), getDeprecatableDirectiveNodes (copy)
	local FieldDefinition = Kind.FIELD_DEFINITION
	local Description = if typeof(p7.astNode) == "table" then p7.astNode.description else nil
	
	return {
		kind = FieldDefinition,
		description = if Description == nil then if Boolean.toJSBoolean(p7.description) then {
			block = true,
			kind = Kind.STRING,
			value = p7.description
		} else nil else Description,
		name = { kind = Kind.NAME, value = p7.name },
		arguments = Array.map(p7.args, function(p10)
			-- upvalues: Callback9 (upval), p8 (copy), p9 (copy)
			return Callback9(p10, p8, p9)
		end),
		type = AstFromTypeFunction(p7.type),
		directives = getDeprecatableDirectiveNodes(p7, p8, p9)
	}
end

Module.astFromField = Callback12

Callback13 = function(p7, p8, p9)
	-- upvalues: Kind (copy), Boolean (copy), AstFromTypeFunction (copy), getDeprecatableDirectiveNodes (copy), AstFromValueFunction (copy), Null (copy)
	local InputValueDefinition = Kind.INPUT_VALUE_DEFINITION
	local Description = if typeof(p7.astNode) == "table" then p7.astNode.description else nil
	local Data = if Description == nil then if Boolean.toJSBoolean(p7.description) then {
		block = true,
		kind = Kind.STRING,
		value = p7.description
	} else nil else Description
	local Name = { kind = Kind.NAME, value = p7.name }
	local AstFromTypeResult = AstFromTypeFunction(p7.type)
	local DeprecatableDirectiveNodes = getDeprecatableDirectiveNodes(p7, p8, p9)
	local AstFromValueResult = AstFromValueFunction(p7.defaultValue, p7.type)
	
	return {
		kind = InputValueDefinition,
		description = Data,
		name = Name,
		type = AstFromTypeResult,
		directives = DeprecatableDirectiveNodes,
		defaultValue = if AstFromValueResult == nil or AstFromValueResult == Null then nil else AstFromValueResult
	}
end

Module.astFromInputField = Callback13

Callback14 = function(p7, p8, p9)
	-- upvalues: Kind (copy), Boolean (copy), getDeprecatableDirectiveNodes (copy)
	local EnumValueDefinition = Kind.ENUM_VALUE_DEFINITION
	local Description = if typeof(p7.astNode) == "table" then p7.astNode.description else nil
	
	return {
		kind = EnumValueDefinition,
		description = if Description == nil then if Boolean.toJSBoolean(p7.description) then {
			block = true,
			kind = Kind.STRING,
			value = p7.description
		} else nil else Description,
		name = { kind = Kind.NAME, value = p7.name },
		directives = getDeprecatableDirectiveNodes(p7, p8, p9)
	}
end

Module.astFromEnumValue = Callback14

Callback11 = function(Reason)
	-- upvalues: Callback15 (ref), GraphQLDeprecatedDirective (copy)
	return Callback15("deprecated", { reason = Reason }, GraphQLDeprecatedDirective)
end

Module.makeDeprecatedDirective = Callback11

Callback15 = function(Value, List, Directive)
	-- upvalues: AstFromValueFunction (copy), Boolean (copy), Kind (copy), AstFromValueUntypedFunction (copy)
	local Arguments = {}
	
	if Directive == nil then
		for Value1 in List do
			local AstFromValueUntypedResult = AstFromValueUntypedFunction(List[tostring(Value1)])
			
			if Boolean.toJSBoolean(AstFromValueUntypedResult) then
				table.insert(Arguments, {
					kind = Kind.ARGUMENT,
					name = { kind = Kind.NAME, value = Value1 },
					value = AstFromValueUntypedResult
				})
			end
		end
	else
		for _, Arg in Directive.args do
			local Name = Arg.name
			local Item = List[tostring(Name)]
			
			if Item ~= nil then
				local AstFromValueResult = AstFromValueFunction(Item, Arg.type)
				
				if Boolean.toJSBoolean(AstFromValueResult) then
					table.insert(Arguments, {
						kind = Kind.ARGUMENT,
						name = { kind = Kind.NAME, value = Name },
						value = AstFromValueResult
					})
				end
			end
		end
	end
	return {
		kind = Kind.DIRECTIVE,
		name = { kind = Kind.NAME, value = Value },
		arguments = Arguments
	}
end

Module.makeDirectiveNode = Callback15

Callback10 = function(p7, List)
	-- upvalues: Array (copy), Callback15 (ref)
	local List1 = {}
	
	for i in List do
		local Item = List[tostring(i)]
		local Directive = if typeof(p7) == "table" then p7:getDirective(i) else nil
		
		if not Array.isArray(Item) or #Item == 0 then
			table.insert(List1, Callback15(i, Item, Directive))
			continue
		end
		for _, Value in Item do
			table.insert(List1, Callback15(i, Value, Directive))
		end
	end
	return List1
end

Module.makeDirectiveNodes = Callback10

return Module