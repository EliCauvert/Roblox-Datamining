-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 11.6ms ]]

local Parent = script.Parent.Parent.Parent
local Parent1 = Parent.Parent
local LuauPolyfillModule = require(Parent1.LuauPolyfill)
local Array = LuauPolyfillModule.Array
local Object = LuauPolyfillModule.Object
local Boolean = LuauPolyfillModule.Boolean
local Set = LuauPolyfillModule.Set
local WeakMap = LuauPolyfillModule.WeakMap
local HttpService = game:GetService("HttpService")
local Null = require(Parent.utilities).NULL
local Callback = nil
local Module = {}
local _ = require(Parent1.GraphQL)
local WrapFunction = require(Parent.optimism).wrap
local InvariantModule = require(Parent.jsutils.invariant)
local InvariantFunction = InvariantModule.invariant
local InvariantError = InvariantModule.InvariantError
local UtilitiesModule = require(script.Parent.Parent.Parent.utilities)
local IsFieldFunction = UtilitiesModule.isField
local ResultKeyNameFromFieldFunction = UtilitiesModule.resultKeyNameFromField
local IsReferenceFunction = UtilitiesModule.isReference
local MakeReferenceFunction = UtilitiesModule.makeReference
local CreateFragmentMapFunction = UtilitiesModule.createFragmentMap
local ShouldIncludeFunction = UtilitiesModule.shouldInclude
local AddTypenameToDocument = UtilitiesModule.addTypenameToDocument
local GetDefaultValuesFunction = UtilitiesModule.getDefaultValues
local GetFragmentDefinitionsFunction = UtilitiesModule.getFragmentDefinitions
local GetMainDefinitionFunction = UtilitiesModule.getMainDefinition
local GetQueryDefinitionFunction = UtilitiesModule.getQueryDefinition
local MergeDeepArrayFunction = UtilitiesModule.mergeDeepArray
local GetFragmentFromSelectionFunction = UtilitiesModule.getFragmentFromSelection
local MaybeDeepFreezeFunction = UtilitiesModule.maybeDeepFreeze
local IsNonNullObjectFunction = UtilitiesModule.isNonNullObject
local _ = UtilitiesModule.canUseWeakMap
local _ = require(script.Parent.Parent.core.types.Cache)
local _ = require(script.Parent.types)
local EntityStoreModule = require(script.Parent.entityStore)
local MaybeDependOnExistenceOfEntityFunction = EntityStoreModule.maybeDependOnExistenceOfEntity
local SupportsResultCachingFunction = EntityStoreModule.supportsResultCaching
local GetTypenameFromStoreObjectFunction = require(script.Parent.helpers).getTypenameFromStoreObject
local _ = require(script.Parent.policies)
local MissingFieldError = require(script.Parent.Parent.core.types.common).MissingFieldError
local ObjectCanonModule = require(script.Parent["object-canon"])
local CanonicalStringifyFunction = ObjectCanonModule.canonicalStringify
local ObjectCanon = ObjectCanonModule.ObjectCanon

local function missingFromInvariant(NewResult, Context)
	-- upvalues: MissingFieldError (copy), Array (copy)
	return MissingFieldError.new(NewResult.message, Array.slice(Context.path), Context.query, Context.variables)
end

local function execSelectionSetKeyArgs(p1)
	return {
		p1.selectionSet,
		p1.objectOrReference,
		p1.context,
		p1.context.canonizeResults
	}
end

local Module1 = {}
Module1.__index = Module1

function Module1:resetCanon()
	-- upvalues: ObjectCanon (copy)
	self.canon = ObjectCanon.new()
end

local function makeSelectionSetCacheKey(_, p1, p2, p3, p4)
	-- upvalues: SupportsResultCachingFunction (copy), IsReferenceFunction (copy)
	if SupportsResultCachingFunction(p3.store) then
		return p3.store:makeCacheKey(p1, IsReferenceFunction(p2) and p2.__ref or p2, p3.varString, p4)
	else
		return nil
	end
end

local function makeSubSelectedCacheKey(_, p1)
	-- upvalues: SupportsResultCachingFunction (copy)
	local Field = p1.field
	local Array = p1.array
	local Context = p1.context
	
	if SupportsResultCachingFunction(Context.store) then
		return Context.store:makeCacheKey(Field, Array, Context.varString)
	else
		return nil
	end
end

function Module1.new(Tbl)
	-- upvalues: Module1 (copy), WeakMap (copy), Object (copy), ObjectCanon (copy), WrapFunction (copy), MaybeDependOnExistenceOfEntityFunction (copy), makeSelectionSetCacheKey (copy), makeSubSelectedCacheKey (copy)
	local Meta = setmetatable({}, Module1)
	Meta.knownResults = WeakMap.new()
	Meta.config = Object.assign(table.clone(Tbl), { addTypename = Tbl.addTypename ~= false })
	Meta.canon = Tbl.canon or ObjectCanon.new()
	Meta.executeSelectionSet = WrapFunction(function(_, p1)
		-- upvalues: Meta (copy), Object (upval), MaybeDependOnExistenceOfEntityFunction (upval)
		local CanonizeResults = p1.context.canonizeResults
		local PeekResult = Meta.executeSelectionSet:peek(table.unpack({
			p1.selectionSet,
			p1.objectOrReference,
			p1.context,
			p1.context.canonizeResults,
			[4] = not CanonizeResults
		}))
		
		if PeekResult == nil then
			MaybeDependOnExistenceOfEntityFunction(p1.context.store, p1.enclosingRef.__ref)
			
			return Meta:execSelectionSetImpl(p1)
		elseif CanonizeResults then
			return Object.assign(table.clone(PeekResult), { result = Meta.canon:admit(PeekResult.result) })
		else
			return PeekResult
		end
	end, {
		max = Meta.config.resultCacheMaxSize,
		keyArgs = function(_, ...)
			local v1 = (...)
			
			return {
				v1.selectionSet,
				v1.objectOrReference,
				v1.context,
				v1.context.canonizeResults
			}
		end,
		makeCacheKey = makeSelectionSetCacheKey
	}, Meta)
	Meta.executeSubSelectedArray = WrapFunction(function(_, p1)
		-- upvalues: MaybeDependOnExistenceOfEntityFunction (upval), Meta (copy)
		MaybeDependOnExistenceOfEntityFunction(p1.context.store, p1.enclosingRef.__ref)
		
		return Meta:execSubSelectedArrayImpl(p1)
	end, {
		max = Meta.config.resultCacheMaxSize,
		makeCacheKey = makeSubSelectedCacheKey
	}, Meta)
	
	return Meta
end

function Module1:diffQueryAgainstStore(p1)
	-- upvalues: Object (copy), GetDefaultValuesFunction (copy), GetQueryDefinitionFunction (copy), MakeReferenceFunction (copy), GetMainDefinitionFunction (copy), CanonicalStringifyFunction (copy), CreateFragmentMapFunction (copy), GetFragmentDefinitionsFunction (copy)
	local Store = p1.store
	local Query = p1.query
	local RootId = p1.rootId
	local Variables = p1.variables
	local ReturnPartialData = p1.returnPartialData
	local CanonizeResults = p1.canonizeResults
	
	if RootId == nil then
		RootId = "ROOT_QUERY"
	end
	if ReturnPartialData == nil then
		ReturnPartialData = true
	end
	if CanonizeResults == nil then
		CanonizeResults = true
	end
	local Policies = self.config.cache.policies
	local AssignResult = Object.assign({}, GetDefaultValuesFunction(GetQueryDefinitionFunction(Query)), Variables)
	local Reference = MakeReferenceFunction(RootId)
	local ExecuteSelectionSetResult = self:executeSelectionSet({
		selectionSet = GetMainDefinitionFunction(Query).selectionSet,
		objectOrReference = Reference,
		enclosingRef = Reference,
		context = {
			store = Store,
			query = Query,
			policies = Policies,
			variables = AssignResult,
			varString = CanonicalStringifyFunction(AssignResult),
			canonizeResults = CanonizeResults,
			fragmentMap = CreateFragmentMapFunction(GetFragmentDefinitionsFunction(Query)),
			path = {}
		}
	})
	local Enabled: boolean = ExecuteSelectionSetResult.missing and #ExecuteSelectionSetResult.missing > 0
	
	if Enabled and not ReturnPartialData then
		error(ExecuteSelectionSetResult.missing[1])
	end
	return {
		result = ExecuteSelectionSetResult.result,
		missing = ExecuteSelectionSetResult.missing,
		complete = not Enabled
	}
end

function Module1:isFresh(p1, p2, p3, p4): boolean
	-- upvalues: SupportsResultCachingFunction (copy)
	if SupportsResultCachingFunction(p4.store) and self.knownResults:get(p1) == p3 then
		local PeekResult = self.executeSelectionSet:peek(p3, p2, p4, self.canon:isKnown(p1))
		
		if PeekResult and p1 == PeekResult.result then
			return true
		end
	end
	return false
end

function Module1:execSelectionSetImpl(p1)
	-- upvalues: missingFromInvariant (copy), InvariantError (copy), Null (copy), Set (copy), ShouldIncludeFunction (copy), IsFieldFunction (copy), ResultKeyNameFromFieldFunction (copy), AddTypenameToDocument (copy), IsReferenceFunction (copy), HttpService (copy), Array (copy), InvariantFunction (copy), GetFragmentFromSelectionFunction (copy), MergeDeepArrayFunction (copy), MaybeDeepFreezeFunction (copy)
	local SelectionSet = p1.selectionSet
	local ObjectOrReference = p1.objectOrReference
	local EnclosingRef = p1.enclosingRef
	local Context = p1.context
	
	if ObjectOrReference.__ref and not Context.policies.rootTypenamesById[ObjectOrReference.__ref] and not Context.store:has(ObjectOrReference.__ref) then
		return {
			result = self.canon.empty,
			missing = {
				missingFromInvariant(InvariantError.new(("Dangling reference to missing %s object"):format(ObjectOrReference.__ref)), Context)
			}
		}
	end
	local Variables = Context.variables
	local Policies = Context.policies
	local List = {}
	local Data = { result = Null }
	local TypenameFieldValue = Context.store:getFieldValue(ObjectOrReference, "__typename")
	
	if self.config.addTypename and type(TypenameFieldValue) == "string" and not Policies.rootIdsByTypename[TypenameFieldValue] then
		table.insert(List, { __typename = TypenameFieldValue })
	end
	local function getMissing() --[[ Line: 412 | Recovered 4 calls inlined by the compiler ]]
		-- upvalues: Data (copy)
		if not Data.missing then
			Data.missing = {}
		end
		return Data.missing
	end
	
	local function handleMissing(ExecuteSelectionSetResult) --[[ Line: 421 | Recovered 2 calls inlined by the compiler ]]
		-- upvalues: Data (copy), getMissing (copy)
		if ExecuteSelectionSetResult.missing then
			local Missing = getMissing()
			
			for _, Value in ExecuteSelectionSetResult.missing do
				table.insert(Missing, Value)
			end
		end
		return ExecuteSelectionSetResult.result
	end
	
	local NewSet = Set.new(SelectionSet.selections)
	
	for _, Field in NewSet do
		if ShouldIncludeFunction(Field, Variables) then
			if not IsFieldFunction(Field) then
				local FragmentFromSelection = GetFragmentFromSelectionFunction(Field, Context.fragmentMap)
				
				if FragmentFromSelection and Policies:fragmentMatches(FragmentFromSelection, TypenameFieldValue) then
					Array.forEach(FragmentFromSelection.selectionSet.selections, NewSet.add, NewSet)
				end
				continue
			end
			local Field1 = Policies:readField({
				fieldName = Field.name.value,
				field = Field,
				variables = Context.variables,
				from = ObjectOrReference
			}, Context)
			local ResultKeyNameFromFieldResult = ResultKeyNameFromFieldFunction(Field)
			table.insert(Context.path, ResultKeyNameFromFieldResult)
			
			if Field1 == nil then
				if not AddTypenameToDocument:added(Field) then
					table.insert(getMissing(), missingFromInvariant(InvariantError.new(("Can't find field '%s' on %s"):format(Field.name.value, IsReferenceFunction(ObjectOrReference) and ObjectOrReference.__ref .. " object" or "object " .. HttpService:JSONEncode(ObjectOrReference))), Context))
				end
			elseif Array.isArray(Field1) then
				local ExecuteSubSelectedArrayResult = self:executeSubSelectedArray({
					field = Field,
					array = Field1,
					enclosingRef = EnclosingRef,
					context = Context
				})
				Field1 = handleMissing(ExecuteSubSelectedArrayResult)
			elseif Field.selectionSet then
				if Field1 ~= Null then
					local ExecuteSelectionSetResult = self:executeSelectionSet({
						selectionSet = Field.selectionSet,
						objectOrReference = Field1,
						enclosingRef = IsReferenceFunction(Field1) and Field1 or EnclosingRef,
						context = Context
					})
					Field1 = handleMissing(ExecuteSelectionSetResult)
				end
			elseif Context.canonizeResults then
				Field1 = self.canon:pass(Field1)
			end
			if Field1 ~= nil then
				table.insert(List, { [ResultKeyNameFromFieldResult] = Field1 })
			end
			local IsRemovedMatch = table.remove(Context.path) == ResultKeyNameFromFieldResult
			
			if not IsRemovedMatch then
				InvariantFunction(IsRemovedMatch)
			end
		end
	end
	local MergeDeepArrayResult = MergeDeepArrayFunction(List)
	
	if Context.canonizeResults then
		Data.result = self.canon:admit(MergeDeepArrayResult)
	else
		Data.result = MaybeDeepFreezeFunction(MergeDeepArrayResult)
	end
	self.knownResults:set(Data.result, SelectionSet)
	
	return Data
end

function Module1.execSubSelectedArrayImpl(p2, p3)
	-- upvalues: InvariantFunction (copy), Array (copy), Null (copy), Boolean (copy), IsReferenceFunction (copy), Callback (ref)
	local Field = p3.field
	local Array1 = p3.array
	local EnclosingRef = p3.enclosingRef
	local Context = p3.context
	local List = nil
	
	local function handleMissing(ExecuteSelectionSetResult, Removed)
		-- upvalues: List (ref), InvariantFunction (upval), Context (copy)
		if ExecuteSelectionSetResult.missing then
			List = List or {}
			local Missing = ExecuteSelectionSetResult.missing
			
			for i = 1, #Missing do
				table.insert(List, Missing[i])
			end
		end
		InvariantFunction(table.remove(Context.path) == Removed)
		
		return ExecuteSelectionSetResult.result
	end
	
	if Field.selectionSet then
		Array1 = Array.filter(Array1, function(p4)
			-- upvalues: Context (copy)
			return Context.store:canRead(p4)
		end)
	end
	local MapResult = Array.map(Array1, function(Array1, Removed)
		-- upvalues: Null (upval), Context (copy), Array (upval), handleMissing (copy), p2 (copy), Field (copy), EnclosingRef (copy), Boolean (upval), IsReferenceFunction (upval), Callback (upval), InvariantFunction (upval)
		if Array1 == Null then
			return Null
		end
		table.insert(Context.path, Removed)
		
		if Array.isArray(Array1) and #Array1 > 0 then
			return (handleMissing(p2:executeSubSelectedArray({
				field = Field,
				array = Array1,
				enclosingRef = EnclosingRef,
				context = Context
			}), Removed))
		end
		if Boolean.toJSBoolean(Field.selectionSet) then
			return (handleMissing(p2:executeSelectionSet({
				selectionSet = Field.selectionSet,
				objectOrReference = Array1,
				enclosingRef = IsReferenceFunction(Array1) and Array1 or EnclosingRef,
				context = Context
			}), Removed))
		end
		if _G.__DEV__ then
			Callback(Context.store, Field, Array1)
		end
		local IsRemovedMatch = table.remove(Context.path) == Removed
		
		if not IsRemovedMatch then
			InvariantFunction(IsRemovedMatch)
		end
		return Array1
	end)
	
	return {
		result = if Context.canonizeResults then p2.canon:admit(MapResult) else MapResult,
		missing = List
	}
end

Module.StoreReader = Module1

Callback = function(Store, Field, Array1)
	-- upvalues: Set (copy), IsNonNullObjectFunction (copy), InvariantFunction (copy), IsReferenceFunction (copy), GetTypenameFromStoreObjectFunction (copy), Array (copy), Object (copy)
	if not Field.selectionSet then
		local NewSet = Set.new({ Array1 })
		
		for _, Value in NewSet do
			if IsNonNullObjectFunction(Value) then
				InvariantFunction(not IsReferenceFunction(Value), ("Missing selection set for object of type %s returned for query field %s"):format(GetTypenameFromStoreObjectFunction(Store, Value) or "nil", Field.name.value))
				Array.forEach(Object.values(Value), NewSet.add, NewSet)
			end
		end
	end
end

return Module