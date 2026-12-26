-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 14.6ms ]]

local Parent = script.Parent.Parent
local Jsutils = Parent.jsutils
local Error1 = Parent.error
local Language = Parent.language
local Type = Parent.type
local Utilities = Parent.utilities
local LuaUtils = Parent.luaUtils
local LuauPolyfillModule = require(Parent.Parent.LuauPolyfill)
local Array = LuauPolyfillModule.Array
local Error2 = LuauPolyfillModule.Error
local Map = LuauPolyfillModule.Map
local Set = LuauPolyfillModule.Set
local InstanceofFunction = LuauPolyfillModule.instanceof
local _ = require(Jsutils.ObjMap)
local _ = require(Jsutils.PromiseOrValue)
local PromiseModule = require(Parent.Parent.Promise)
local NullModule = require(LuaUtils.null)
local IsNillishFunction = require(LuaUtils.isNillish).isNillish
local InspectFunction = require(Jsutils.inspect).inspect
local Memoize3Function = require(Jsutils.memoize3).memoize3
local InvariantFunction = require(Jsutils.invariant).invariant
local DevAssertFunction = require(Jsutils.devAssert).devAssert
local IsPromiseFunction = require(Jsutils.isPromise).isPromise
local IsObjectLikeFunction = require(Jsutils.isObjectLike).isObjectLike
local PromiseReduceFunction = require(Jsutils.promiseReduce).promiseReduce
local PromiseForObjectFunction = require(Jsutils.promiseForObject).promiseForObject
local PathModule = require(Jsutils.Path)
local AddPathFunction = PathModule.addPath
local PathToArrayFunction = PathModule.pathToArray
local IsIteratableObjectFunction = require(Jsutils.isIteratableObject).isIteratableObject
local _ = require(Error1.formatError)
local GraphQLError = require(Error1.GraphQLError).GraphQLError
local LocatedErrorFunction = require(Error1.locatedError).locatedError
local _ = require(Language.ast)
local Kind = require(Parent.language.kinds).Kind
local _ = require(Type.schema)
local DefinitionModule = require(Type.definition)
local AssertValidSchemaFunction = require(Type.validate).assertValidSchema
local IntrospectionModule = require(Type.introspection)
local SchemaMetaFieldDef = IntrospectionModule.SchemaMetaFieldDef
local TypeMetaFieldDef = IntrospectionModule.TypeMetaFieldDef
local TypeNameMetaFieldDef = IntrospectionModule.TypeNameMetaFieldDef
local DirectivesModule = require(Type.directives)
local GraphQLIncludeDirective = DirectivesModule.GraphQLIncludeDirective
local GraphQLSkipDirective = DirectivesModule.GraphQLSkipDirective
local IsObjectTypeFunction = DefinitionModule.isObjectType
local IsAbstractTypeFunction = DefinitionModule.isAbstractType
local IsLeafTypeFunction = DefinitionModule.isLeafType
local IsListTypeFunction = DefinitionModule.isListType
local IsNonNullTypeFunction = DefinitionModule.isNonNullType
local TypeFromASTFunction = require(Utilities.typeFromAST).typeFromAST
local GetOperationRootTypeFunction = require(Utilities.getOperationRootType).getOperationRootType
local ValuesModule = require(script.Parent.values)
local GetVariableValuesFunction = ValuesModule.getVariableValues
local GetArgumentValuesFunction = ValuesModule.getArgumentValues
local GetDirectiveValuesFunction = ValuesModule.getDirectiveValues
local execute = nil
local Callback1 = nil
local Callback2 = nil
local Callback4 = nil
local Callback10 = nil
local DefaultTypeResolver = nil
local DefaultFieldResolver = nil
local Callback9 = nil
local Callback3 = nil
local Callback = nil
local ExecuteFieldsSerially = nil
local ExecuteFields = nil
local Callback6 = nil
local Callback8 = nil
local Callback7 = nil
local Callback5 = nil
local Callback11 = nil
local Callback12 = nil
local Callback13 = nil
local Callback14 = nil
local Callback15 = nil
local Callback18 = nil
local Callback16 = nil
local Callback19 = nil
local Callback17 = nil
local Callback20 = nil

execute = function(p1)
	-- upvalues: Callback1 (ref), Callback2 (ref), Array (copy), Callback (ref), Callback3 (ref)
	local Schema = p1.schema
	local Document = p1.document
	local RootValue = p1.rootValue
	local ContextValue = p1.contextValue
	local VariableValues = p1.variableValues
	local OperationName = p1.operationName
	local FieldResolver = p1.fieldResolver
	local TypeResolver = p1.typeResolver
	Callback1(Schema, Document, VariableValues)
	local CallbackResult = Callback2(Schema, Document, RootValue, ContextValue, VariableValues, OperationName, FieldResolver, TypeResolver)
	
	if Array.isArray(CallbackResult) or not CallbackResult.schema then
		return { errors = CallbackResult }
	else
		return Callback3(CallbackResult, (Callback(CallbackResult, CallbackResult.operation, RootValue)))
	end
end

local function executeSync(p1)
	-- upvalues: execute (ref), IsPromiseFunction (copy), Error2 (copy)
	local ExecuteResult = execute(p1)
	
	if IsPromiseFunction(ExecuteResult) then
		error(Error2.new("GraphQL execution failed to complete synchronously."))
	end
	return ExecuteResult
end

Callback3 = function(Errors, Data)
	-- upvalues: IsPromiseFunction (copy), Callback3 (ref)
	if IsPromiseFunction(Data) then
		return Data:andThen(function(Result)
			-- upvalues: Callback3 (upval), Errors (copy)
			return Callback3(Errors, Result)
		end)
	else
		return if #Errors.errors == 0 then { data = Data } else { errors = Errors.errors, data = Data }
	end
end

Callback1 = function(Schema, Document, VariableValues)
	-- upvalues: DevAssertFunction (copy), AssertValidSchemaFunction (copy), IsObjectLikeFunction (copy)
	DevAssertFunction(Document, "Must provide document.")
	AssertValidSchemaFunction(Schema)
	DevAssertFunction(VariableValues == nil or IsObjectLikeFunction(VariableValues), "Variables must be provided as an Object where each property is a variable value. Perhaps look to see if an unparsed JSON string was provided.")
end

Callback2 = function(Schema, Document, RootValue, ContextValue, VariableValues, OperationName, FieldResolver, TypeResolver)
	-- upvalues: Kind (copy), GraphQLError (copy), GetVariableValuesFunction (copy), DefaultFieldResolver (ref), DefaultTypeResolver (ref)
	local Operation = nil
	local Fragments = {}
	
	for _, Definition in ipairs(Document.definitions) do
		if Definition.kind ~= Kind.OPERATION_DEFINITION then
			if Definition.kind == Kind.FRAGMENT_DEFINITION then
				Fragments[Definition.name.value] = Definition
			end
			continue
		end
		if OperationName == nil then
			if Operation ~= nil then
				return {
					GraphQLError.new("Must provide operation name if query contains multiple operations.")
				}
			end
			Operation = Definition
		elseif (Definition.name and Definition.name.value) == OperationName then
			Operation = Definition
		end
	end
	if Operation then
		local VariableValues1 = GetVariableValuesFunction(Schema, Operation.variableDefinitions or {}, if VariableValues then VariableValues else {}, { maxErrors = 50 })
		
		return if VariableValues1.errors then VariableValues1.errors else {
			schema = Schema,
			fragments = Fragments,
			rootValue = RootValue,
			contextValue = ContextValue,
			operation = Operation,
			variableValues = VariableValues1.coerced,
			fieldResolver = FieldResolver or DefaultFieldResolver,
			typeResolver = TypeResolver or DefaultTypeResolver,
			errors = {}
		}
	else
		return if OperationName == nil then { GraphQLError.new("Must provide an operation.") } else {
			GraphQLError.new(("Unknown operation named \"%s\"."):format(OperationName))
		}
	end
end

Callback = function(Errors, Operation, RootValue)
	-- upvalues: GetOperationRootTypeFunction (copy), Callback4 (ref), Map (copy), ExecuteFieldsSerially (ref), ExecuteFields (ref), IsPromiseFunction (copy), PromiseModule (copy), NullModule (copy)
	local OperationRootType = GetOperationRootTypeFunction(Errors.schema, Operation)
	local CallbackResult = Callback4(Errors, OperationRootType, Operation.selectionSet, Map.new(), {})
	local Success = nil
	local Result = nil
	
	if Operation.operation == "mutation" then
		Success, Result = pcall(ExecuteFieldsSerially, Errors, OperationRootType, RootValue, nil, CallbackResult)
	else
		Success, Result = pcall(ExecuteFields, Errors, OperationRootType, RootValue, nil, CallbackResult)
	end
	if IsPromiseFunction(Result) then
		return Result:andThen(nil, function(p1)
			-- upvalues: Errors (copy), PromiseModule (upval), NullModule (upval)
			table.insert(Errors.errors, p1)
			
			return PromiseModule.resolve(NullModule)
		end)
	elseif Success then
		return Result
	else
		table.insert(Errors.errors, Result)
		
		return NullModule
	end
end

ExecuteFieldsSerially = function(p1, p2, p3, p4, p5)
	-- upvalues: PromiseReduceFunction (copy), AddPathFunction (copy), Callback5 (ref), IsPromiseFunction (copy)
	return PromiseReduceFunction(p5:keys(), function(Promises, Key)
		-- upvalues: p5 (copy), AddPathFunction (upval), p4 (copy), p2 (copy), Callback5 (upval), p1 (copy), p3 (copy), IsPromiseFunction (upval)
		local CallbackResult = Callback5(p1, p2, p3, p5[Key], (AddPathFunction(p4, Key, p2.name)))
		
		if CallbackResult == nil then
			return Promises
		elseif IsPromiseFunction(CallbackResult) then
			return CallbackResult:andThen(function(Result)
				-- upvalues: Promises (copy), Key (copy)
				Promises[Key] = Result
				
				return Promises
			end)
		else
			Promises[Key] = CallbackResult
			
			return Promises
		end
	end, {})
end

ExecuteFields = function(p1, p2, p3, p4, p5)
	-- upvalues: AddPathFunction (copy), Callback5 (ref), IsPromiseFunction (copy), PromiseForObjectFunction (copy)
	local T = {}
	local Flag = false
	
	for _, Value in ipairs(p5:keys()) do
		local CallbackResult = Callback5(p1, p2, p3, p5[Value], (AddPathFunction(p4, Value, p2.name)))
		
		if CallbackResult ~= nil then
			T[Value] = CallbackResult
			
			if IsPromiseFunction(CallbackResult) then
				Flag = true
			end
		end
	end
	if Flag then
		return PromiseForObjectFunction(T)
	else
		return T
	end
end

Callback4 = function(p6, p7, SelectionSet, NewResult, p8)
	-- upvalues: Kind (copy), Callback6 (ref), Callback7 (ref), Callback8 (ref), Callback4 (ref)
	for _, Selection in ipairs(SelectionSet.selections) do
		if Selection.kind == Kind.FIELD then
			if Callback6(p6, Selection) then
				local CallbackResult = Callback7(Selection)
				
				if not NewResult[CallbackResult] then
					NewResult[CallbackResult] = {}
				end
				table.insert(NewResult[CallbackResult], Selection)
			end
		elseif Selection.kind == Kind.INLINE_FRAGMENT then
			if Callback6(p6, Selection) and Callback8(p6, Selection, p7) then
				Callback4(p6, p7, Selection.selectionSet, NewResult, p8)
			end
		elseif Selection.kind == Kind.FRAGMENT_SPREAD then
			local Value = Selection.name.value
			
			if not p8[Value] and Callback6(p6, Selection) then
				p8[Value] = true
				local Fragment = p6.fragments[Value]
				
				if Fragment and Callback8(p6, Fragment, p7) then
					Callback4(p6, p7, Fragment.selectionSet, NewResult, p8)
				end
			end
		end
	end
	return NewResult
end

Callback6 = function(p9, p10): boolean
	-- upvalues: GetDirectiveValuesFunction (copy), GraphQLSkipDirective (copy), GraphQLIncludeDirective (copy)
	local DirectiveValues = GetDirectiveValuesFunction(GraphQLSkipDirective, p10, p9.variableValues)
	
	if (DirectiveValues and DirectiveValues["if"]) == true then
		return false
	else
		local DirectiveValues1 = GetDirectiveValuesFunction(GraphQLIncludeDirective, p10, p9.variableValues)
		
		return (DirectiveValues1 and DirectiveValues1["if"]) ~= false
	end
end

Callback8 = function(p9, Fragment, p10)
	-- upvalues: TypeFromASTFunction (copy), IsAbstractTypeFunction (copy)
	local TypeCondition = Fragment.typeCondition
	
	if not TypeCondition then
		return true
	end
	local TypeFromASTResult = TypeFromASTFunction(p9.schema, TypeCondition)
	
	if TypeFromASTResult == p10 then
		return true
	elseif IsAbstractTypeFunction(TypeFromASTResult) then
		return p9.schema:isSubType(TypeFromASTResult, p10)
	else
		return false
	end
end

Callback7 = function(p9)
	return if p9.alias then p9.alias.value else p9.name.value
end

Callback5 = function(ResolveInfo, ParentType, p9, Entry, Path)
	-- upvalues: Callback9 (ref), Callback10 (ref), GetArgumentValuesFunction (copy), IsPromiseFunction (copy), Callback12 (ref), LocatedErrorFunction (copy), PathToArrayFunction (copy), Callback11 (ref)
	local CallbackResult = Callback9(ResolveInfo.schema, ParentType, Entry[1].name.value)
	
	if not CallbackResult then return end
	local Type = CallbackResult.type
	local Resolve = if CallbackResult.resolve then CallbackResult.resolve else ResolveInfo.fieldResolver
	local CallbackResult1 = Callback10(ResolveInfo, CallbackResult, Entry, ParentType, Path)
	local Success, Result = pcall(function()
		-- upvalues: GetArgumentValuesFunction (upval), CallbackResult (copy), Entry (copy), ResolveInfo (copy), Resolve (copy), p9 (copy), CallbackResult1 (copy), IsPromiseFunction (upval), Callback12 (upval), Type (copy), Path (copy), LocatedErrorFunction (upval), PathToArrayFunction (upval), Callback11 (upval)
		local ResolveResult = Resolve(p9, GetArgumentValuesFunction(CallbackResult, Entry[1], ResolveInfo.variableValues), ResolveInfo.contextValue, CallbackResult1)
		local CallbackResult2 = if IsPromiseFunction(ResolveResult) then ResolveResult:andThen(function(Result)
			-- upvalues: Callback12 (upval), ResolveInfo (upval), Type (upval), Entry (upval), CallbackResult1 (upval), Path (upval)
			return Callback12(ResolveInfo, Type, Entry, CallbackResult1, Path, Result)
		end) else Callback12(ResolveInfo, Type, Entry, CallbackResult1, Path, ResolveResult)
		
		if IsPromiseFunction(CallbackResult2) then
			return CallbackResult2:andThen(nil, function(p10)
				-- upvalues: LocatedErrorFunction (upval), Entry (upval), PathToArrayFunction (upval), Path (upval), Callback11 (upval), Type (upval), ResolveInfo (upval)
				return Callback11(LocatedErrorFunction(p10, Entry, PathToArrayFunction(Path)), Type, ResolveInfo)
			end)
		else
			return CallbackResult2
		end
	end)
	
	if Success then
		return Result
	else
		return Callback11(LocatedErrorFunction(Result, Entry, PathToArrayFunction(Path)), Type, ResolveInfo)
	end
end

Callback10 = function(ResolveInfo, p9, FieldNodes, ParentType, Path)
	return {
		fieldName = p9.name,
		fieldNodes = FieldNodes,
		returnType = p9.type,
		parentType = ParentType,
		path = Path,
		schema = ResolveInfo.schema,
		fragments = ResolveInfo.fragments,
		rootValue = ResolveInfo.rootValue,
		operation = ResolveInfo.operation,
		variableValues = ResolveInfo.variableValues
	}
end

Callback11 = function(p9, OfType, p10)
	-- upvalues: IsNonNullTypeFunction (copy), NullModule (copy)
	if IsNonNullTypeFunction(OfType) then
		error(p9)
	end
	table.insert(p10.errors, p9)
	
	return NullModule
end

Callback12 = function(p9, OfType, FieldNodes, ResolveInfo, Path, Promise)
	-- upvalues: InstanceofFunction (copy), Error2 (copy), IsNonNullTypeFunction (copy), Callback12 (ref), IsNillishFunction (copy), NullModule (copy), IsListTypeFunction (copy), Callback13 (ref), IsLeafTypeFunction (copy), Callback14 (ref), IsAbstractTypeFunction (copy), Callback15 (ref), IsObjectTypeFunction (copy), Callback16 (ref), InvariantFunction (copy), InspectFunction (copy)
	if InstanceofFunction(Promise, Error2) then
		error(Promise)
	end
	if IsNonNullTypeFunction(OfType) then
		local CallbackResult = Callback12(p9, OfType.ofType, FieldNodes, ResolveInfo, Path, Promise)
		
		if IsNillishFunction(CallbackResult) then
			error(Error2.new(("Cannot return null for non-nullable field %s.%s."):format(ResolveInfo.parentType.name, ResolveInfo.fieldName)))
		end
		return CallbackResult
	elseif IsNillishFunction(Promise) then
		return NullModule
	elseif IsListTypeFunction(OfType) then
		return Callback13(p9, OfType, FieldNodes, ResolveInfo, Path, Promise)
	elseif IsLeafTypeFunction(OfType) then
		return Callback14(OfType, Promise)
	elseif IsAbstractTypeFunction(OfType) then
		return Callback15(p9, OfType, FieldNodes, ResolveInfo, Path, Promise)
	elseif IsObjectTypeFunction(OfType) then
		return Callback16(p9, OfType, FieldNodes, ResolveInfo, Path, Promise)
	else
		InvariantFunction(false, "Cannot complete value of unexpected output type: " .. InspectFunction(OfType))
		assert(false, "Cannot complete value of unexpected output type: " .. InspectFunction(OfType))
	end
end

Callback13 = function(p9, p10, p11, ResolveInfo, p12, List)
	-- upvalues: InstanceofFunction (copy), Set (copy), IsIteratableObjectFunction (copy), GraphQLError (copy), Array (copy), AddPathFunction (copy), IsPromiseFunction (copy), Callback12 (ref), LocatedErrorFunction (copy), PathToArrayFunction (copy), Callback11 (ref), PromiseModule (copy)
	if InstanceofFunction(List, Set) then
		local List1 = {}
		
		for _, Value in List do
			table.insert(List1, Value)
		end
		List = List1
	end
	if not IsIteratableObjectFunction(List) then
		error(GraphQLError.new(("Expected Iterable, but did not find one for field \"%s.%s\"."):format(ResolveInfo.parentType.name, ResolveInfo.fieldName)))
	end
	local OfType = p10.ofType
	local Flag = false
	local Flag1 = false
	local FromResult = Array.from(List, function(Promise, p13)
		-- upvalues: AddPathFunction (upval), p12 (copy), IsPromiseFunction (upval), Callback12 (upval), p9 (copy), OfType (copy), p11 (copy), ResolveInfo (copy), Flag (ref), LocatedErrorFunction (upval), PathToArrayFunction (upval), Callback11 (upval), Flag1 (ref)
		local AddPathResult = AddPathFunction(p12, p13, nil)
		local Success, Result = pcall(function()
			-- upvalues: IsPromiseFunction (upval), Promise (copy), Callback12 (upval), p9 (upval), OfType (upval), p11 (upval), ResolveInfo (upval), AddPathResult (copy), Flag (upval), LocatedErrorFunction (upval), PathToArrayFunction (upval), Callback11 (upval), Flag1 (upval)
			local CallbackResult = if IsPromiseFunction(Promise) then Promise:andThen(function(Result)
				-- upvalues: Callback12 (upval), p9 (upval), OfType (upval), p11 (upval), ResolveInfo (upval), AddPathResult (upval)
				return Callback12(p9, OfType, p11, ResolveInfo, AddPathResult, Result)
			end) else Callback12(p9, OfType, p11, ResolveInfo, AddPathResult, Promise)
			
			if IsPromiseFunction(CallbackResult) then
				Flag = true
				
				return CallbackResult:andThen(nil, function(p14)
					-- upvalues: LocatedErrorFunction (upval), p11 (upval), PathToArrayFunction (upval), AddPathResult (upval), Callback11 (upval), OfType (upval), p9 (upval)
					return Callback11(LocatedErrorFunction(p14, p11, PathToArrayFunction(AddPathResult)), OfType, p9)
				end)
			else
				Flag1 = true
				
				return CallbackResult
			end
		end)
		
		if Success then
			return Result
		else
			return Callback11(LocatedErrorFunction(Result, p11, PathToArrayFunction(AddPathResult)), OfType, p9)
		end
	end)
	
	if Flag1 and Flag then
		FromResult = Array.map(FromResult, function(p13)
			-- upvalues: IsPromiseFunction (upval), PromiseModule (upval)
			return if IsPromiseFunction(p13) then p13 else PromiseModule.resolve(p13)
		end)
	end
	return if Flag then PromiseModule.all(FromResult) else FromResult
end

Callback14 = function(p13, p14)
	-- upvalues: Error2 (copy), InspectFunction (copy)
	local SerializeResult = p13:serialize(p14)
	
	if SerializeResult == nil then
		error(Error2.new(("Expected a value of type \"%s\" but "):format(InspectFunction(p13)) .. ("received: %s"):format(InspectFunction(p14))))
	end
	return SerializeResult
end

Callback15 = function(p13, p14, p15, p16, p17, p18)
	-- upvalues: IsPromiseFunction (copy), Callback16 (ref), Callback18 (ref)
	local Promise = (if p14.resolveType then p14.resolveType else p13.typeResolver)(p18, p13.contextValue, p16, p14)
	
	if IsPromiseFunction(Promise) then
		return Promise:andThen(function(Result)
			-- upvalues: Callback16 (upval), p13 (copy), Callback18 (upval), p14 (copy), p15 (copy), p16 (copy), p18 (copy), p17 (copy)
			return Callback16(p13, Callback18(Result, p13, p14, p15, p16, p18), p15, p16, p17, p18)
		end)
	else
		return Callback16(p13, Callback18(Promise, p13, p14, p15, p16, p18), p15, p16, p17, p18)
	end
end

Callback18 = function(Promise, p13, p14, p15, ResolveInfo, p16)
	-- upvalues: GraphQLError (copy), IsObjectTypeFunction (copy), InspectFunction (copy)
	if Promise == nil then
		error(GraphQLError.new(("Abstract type \"%s\" must resolve to an Object type at runtime for field \"%s.%s\". Either the \"%s\" type should provide a \"resolveType\" function or each possible type should provide an \"isTypeOf\" function."):format(p14.name, ResolveInfo.parentType.name, ResolveInfo.fieldName, p14.name), p15))
	end
	if IsObjectTypeFunction(Promise) then
		error(GraphQLError.new("Support for returning GraphQLObjectType from resolveType was removed in graphql-js@16.0.0 please return type name instead."))
	end
	if typeof(Promise) ~= "string" then
		error(GraphQLError.new(("Abstract type \"%s\" must resolve to an Object type at runtime for field \"%s.%s\" with "):format(p14.name, ResolveInfo.parentType.name, ResolveInfo.fieldName) .. ("value %s, received \"%s\"."):format(InspectFunction(p16), InspectFunction(Promise))))
	end
	local Type = p13.schema:getType(Promise)
	
	if Type == nil then
		error(GraphQLError.new(("Abstract type \"%s\" was resolve to a type \"%s\" that does not exist inside schema."):format(p14.name, Promise), p15))
	end
	if not IsObjectTypeFunction(Type) then
		error(GraphQLError.new(("Abstract type \"%s\" was resolve to a non-object type \"%s\"."):format(p14.name, Promise), p15))
	end
	if not p13.schema:isSubType(p14, Type) then
		error(GraphQLError.new(("Runtime Object type \"%s\" is not a possible type for \"%s\"."):format(Type.name, p14.name), p15))
	end
	return Type
end

Callback16 = function(p13, p14, p15, p16, p17, p18)
	-- upvalues: IsPromiseFunction (copy), Callback19 (ref), Callback17 (ref)
	if p14.isTypeOf ~= nil then
		local IsTypeOf = p14.isTypeOf(p14, p18, p13.contextValue, p16)
		
		if IsPromiseFunction(IsTypeOf) then
			return IsTypeOf:andThen(function(Result)
				-- upvalues: Callback19 (upval), p14 (copy), p18 (copy), p15 (copy), Callback17 (upval), p13 (copy), p17 (copy)
				if not Result then
					error(Callback19(p14, p18, p15))
				end
				return Callback17(p13, p14, p15, p17, p18)
			end)
		end
		if not IsTypeOf then
			error(Callback19(p14, p18, p15))
		end
	end
	return Callback17(p13, p14, p15, p17, p18)
end

Callback19 = function(p13, p14, p15)
	-- upvalues: GraphQLError (copy), InspectFunction (copy)
	return GraphQLError.new(("Expected value of type \"%s\" but got: %s."):format(p13.name, InspectFunction(p14)), p15)
end

Callback17 = function(p13, p14, p15, p16, p17)
	-- upvalues: Callback20 (ref), ExecuteFields (ref)
	return ExecuteFields(p13, p14, p17, p16, (Callback20(p13, p14, p15)))
end

Callback20 = Memoize3Function(function(p13, p14, List)
	-- upvalues: Map (copy), Callback4 (ref)
	local NewMap = Map.new()
	local T = {}
	
	for _, Value in ipairs(List) do
		if Value.selectionSet then
			NewMap = Callback4(p13, p14, Value.selectionSet, NewMap, T)
		end
	end
	return NewMap
end)

DefaultTypeResolver = function(p15, p16, p17, p18)
	-- upvalues: IsObjectLikeFunction (copy), IsPromiseFunction (copy), PromiseModule (copy)
	if IsObjectLikeFunction(p15) and typeof(p15.__typename) == "string" then
		return p15.__typename
	end
	local PossibleTypes = p17.schema:getPossibleTypes(p18)
	local T = {}
	local PossibleType = nil
	
	for i = 1, #PossibleTypes do
		PossibleType = PossibleTypes[i]
		
		if PossibleType.isTypeOf then
			local IsTypeOf = PossibleType:isTypeOf(p15, p16, p17)
			
			if IsPromiseFunction(IsTypeOf) then
				T[i] = IsTypeOf
			elseif IsTypeOf then
				return PossibleType.name
			end
		end
	end
	if #T > 0 then
		return PromiseModule.all(T):andThen(function(Result)
			-- upvalues: PossibleTypes (copy)
			for i = 1, #Result do
				if Result[i] then
					return PossibleTypes[i].name
				end
			end
			return nil
		end)
	else
		return nil
	end
end

DefaultFieldResolver = function(p19, p20, p21, p22)
	-- upvalues: IsObjectLikeFunction (copy)
	if not IsObjectLikeFunction(p19) and typeof(p19) ~= "function" then
		return nil
	end
	local v1 = p19[p22.fieldName]
	
	if typeof(v1) == "function" then
		return p19[p22.fieldName](p19, p20, p21, p22)
	else
		return v1
	end
end

Callback9 = function(Schema, QueryType, Name)
	-- upvalues: SchemaMetaFieldDef (copy), TypeMetaFieldDef (copy), TypeNameMetaFieldDef (copy)
	if Name == SchemaMetaFieldDef.name and Schema:getQueryType() == QueryType then
		return SchemaMetaFieldDef
	elseif Name == TypeMetaFieldDef.name and Schema:getQueryType() == QueryType then
		return TypeMetaFieldDef
	elseif Name == TypeNameMetaFieldDef.name then
		return TypeNameMetaFieldDef
	else
		return QueryType:getFields():get(Name)
	end
end

return {
	execute = execute,
	executeSync = executeSync,
	assertValidExecutionArguments = Callback1,
	buildExecutionContext = Callback2,
	collectFields = Callback4,
	buildResolveInfo = Callback10,
	getFieldDef = Callback9,
	defaultFieldResolver = DefaultFieldResolver,
	defaultTypeResolver = DefaultTypeResolver
}