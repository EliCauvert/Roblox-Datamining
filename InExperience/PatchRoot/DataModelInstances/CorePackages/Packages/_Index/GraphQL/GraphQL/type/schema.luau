-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 7.7ms ]]

local Parent = script.Parent.Parent
local LuaUtils = Parent.luaUtils
local LuauPolyfillModule = require(Parent.Parent.LuauPolyfill)
local Array = LuauPolyfillModule.Array
local Error1 = LuauPolyfillModule.Error
local Map = LuauPolyfillModule.Map
local Set = LuauPolyfillModule.Set
local IsNillishModule = require(LuaUtils.isNillish)
local IsNillishFunction = IsNillishModule.isNillish
local IsNotNillishFunction = IsNillishModule.isNotNillish
local _ = require(LuaUtils.null)
local Jsutils = Parent.jsutils
local InspectFunction = require(Jsutils.inspect).inspect
local ToObjMapFunction = require(Jsutils.toObjMap).toObjMap
local DevAssertFunction = require(Jsutils.devAssert).devAssert
local InstanceOfModule = require(Jsutils.instanceOf)
local IsObjectLikeFunction = require(Jsutils.isObjectLike).isObjectLike
local Schema = require(script.Parent.introspection).__Schema
local _ = require(Parent.language.ast)
local _ = require(Parent.error.GraphQLError)
local DirectivesModule = require(script.Parent.directives)
local IsDirectiveFunction = DirectivesModule.isDirective
local SpecifiedDirectives = DirectivesModule.specifiedDirectives
local _ = require(Jsutils.ObjMap)
local DefinitionModule = require(script.Parent.definition)
local IsObjectTypeFunction = DefinitionModule.isObjectType
local IsInterfaceTypeFunction = DefinitionModule.isInterfaceType
local IsUnionTypeFunction = DefinitionModule.isUnionType
local IsInputObjectTypeFunction = DefinitionModule.isInputObjectType
local GetNamedTypeFunction = DefinitionModule.getNamedType
local Module = nil
local Callback = nil

local function isSchema(p1)
	-- upvalues: InstanceOfModule (copy), Module (ref)
	return InstanceOfModule(p1, Module)
end

local function assertSchema(p1)
	-- upvalues: InstanceOfModule (copy), Module (ref), Error1 (copy), InspectFunction (copy)
	if not InstanceOfModule(p1, Module) then
		error(Error1.new(("Expected %s to be a GraphQL schema."):format(InspectFunction(p1))))
	end
	return p1
end

Module = {}
Module.__index = Module

function Module.new(Message)
	-- upvalues: Module (ref), DevAssertFunction (copy), IsObjectLikeFunction (copy), Array (copy), InspectFunction (copy), ToObjMapFunction (copy), SpecifiedDirectives (copy), Set (copy), Callback (ref), IsNotNillishFunction (copy), IsDirectiveFunction (copy), Schema (copy), Map (copy), IsNillishFunction (copy), Error1 (copy), IsInterfaceTypeFunction (copy), IsObjectTypeFunction (copy)
	local Meta = setmetatable({}, Module)
	Meta.__validationErrors = nil
	
	if Message.assumeValid == true then
		Meta.__validationErrors = {}
	end
	DevAssertFunction(IsObjectLikeFunction(Message), "Must provide configuration object.")
	DevAssertFunction(not Message.types or Array.isArray(Message.types), ("\"types\" must be Array if provided but got: %s."):format(InspectFunction(Message.types)))
	DevAssertFunction(not Message.directives or Array.isArray(Message.directives), "\"directives\" must be Array if provided but got: " .. ("%s."):format(InspectFunction(Message.directives)))
	Meta.description = Message.description
	Meta.extensions = if Message.extensions then ToObjMapFunction(Message.extensions) else nil
	Meta.astNode = Message.astNode
	Meta.extensionASTNodes = Message.extensionASTNodes
	Meta._queryType = Message.query
	Meta._mutationType = Message.mutation
	Meta._subscriptionType = Message.subscription
	Meta._directives = Message.directives or SpecifiedDirectives
	local NewSet = Set.new()
	
	for _, Value in ipairs(Message.types or {}) do
		NewSet:add(Value)
	end
	if Message.types ~= nil then
		for _, Type in ipairs(Message.types) do
			NewSet:delete(Type)
			Callback(Type, NewSet)
		end
	end
	if IsNotNillishFunction(Meta._queryType) then
		Callback(Meta._queryType, NewSet)
	end
	if IsNotNillishFunction(Meta._mutationType) then
		Callback(Meta._mutationType, NewSet)
	end
	if IsNotNillishFunction(Meta._subscriptionType) then
		Callback(Meta._subscriptionType, NewSet)
	end
	for _, Directive in ipairs(Meta._directives) do
		if IsDirectiveFunction(Directive) then
			for _, Arg in ipairs(Directive.args) do
				Callback(Arg.type, NewSet)
			end
		end
	end
	Callback(Schema, NewSet)
	Meta._typeMap = Map.new()
	Meta._subTypeMap = Map.new()
	Meta._implementationsMap = Map.new()
	
	for _, Value1 in NewSet do
		if not IsNillishFunction(Value1) then
			local Name = if typeof(Value1) == "table" then Value1.name else tostring(Value1)
			DevAssertFunction(Name and Name ~= "", "One of the provided types for building the Schema is missing a name.")
			
			if Meta._typeMap:has(Name) then
				error(Error1.new(("Schema must contain uniquely named types but contains multiple types named \"%s\"."):format(Name)))
			end
			Meta._typeMap:set(Name, Value1)
			
			if IsInterfaceTypeFunction(Value1) then
				for _, Interface in ipairs(Value1:getInterfaces()) do
					if IsInterfaceTypeFunction(Interface) then
						local GetResult = Meta._implementationsMap:get(Interface.name)
						
						if GetResult == nil then
							GetResult = { objects = {}, interfaces = {} }
							Meta._implementationsMap:set(Interface.name, GetResult)
						end
						table.insert(GetResult.interfaces, Value1)
					end
				end
			elseif IsObjectTypeFunction(Value1) then
				for _, Interface in ipairs(Value1:getInterfaces()) do
					if IsInterfaceTypeFunction(Interface) then
						local GetResult = Meta._implementationsMap:get(Interface.name)
						
						if GetResult == nil then
							GetResult = { objects = {}, interfaces = {} }
							Meta._implementationsMap:set(Interface.name, GetResult)
						end
						table.insert(GetResult.objects, Value1)
					end
				end
			end
		end
	end
	return Meta
end

function Module:getQueryType()
	return self._queryType
end

function Module:getMutationType()
	return self._mutationType
end

function Module:getSubscriptionType()
	return self._subscriptionType
end

function Module:getTypeMap()
	return self._typeMap
end

function Module:getType(p1)
	return self:getTypeMap()[p1]
end

function Module:getPossibleTypes(p1)
	-- upvalues: IsUnionTypeFunction (copy)
	if IsUnionTypeFunction(p1) then
		return p1:getTypes()
	else
		return self:getImplementations(p1).objects
	end
end

function Module:getImplementations(p1)
	return self._implementationsMap:get(p1.name) or { objects = {}, interfaces = {} }
end

function Module:isSubType(p1, p2): boolean
	-- upvalues: IsUnionTypeFunction (copy)
	local SubType = self._subTypeMap[p1.name]
	
	if SubType == nil then
		SubType = {}
		
		if IsUnionTypeFunction(p1) then
			for _, Type in ipairs(p1:getTypes()) do
				SubType[Type.name] = true
			end
		else
			local Implementations = self:getImplementations(p1)
			
			for _, Object in ipairs(Implementations.objects) do
				SubType[Object.name] = true
			end
			for _, Interface in ipairs(Implementations.interfaces) do
				SubType[Interface.name] = true
			end
		end
		self._subTypeMap:set(p1.name, SubType)
	end
	return SubType[p2.name] ~= nil
end

function Module:getDirectives()
	return self._directives
end

function Module:getDirective(Name)
	-- upvalues: Array (copy)
	return Array.find(self:getDirectives(), function(p3): boolean
		-- upvalues: Name (copy)
		return p3.name == Name
	end)
end

function Module:toConfig()
	-- upvalues: Array (copy)
	return {
		description = self.description,
		query = self:getQueryType(),
		mutation = self:getMutationType(),
		subscription = self:getSubscriptionType(),
		types = self:getTypeMap():values(),
		directives = Array.slice(self:getDirectives()),
		extensions = self.extensions,
		astNode = self.astNode,
		extensionASTNodes = self.extensionASTNodes or {},
		assumeValid = self.__validationErrors ~= nil
	}
end

function Module:__tostring(): string
	return "GraphQLSchema"
end

Callback = function(Type, NewResult)
	-- upvalues: GetNamedTypeFunction (copy), IsUnionTypeFunction (copy), Callback (ref), IsObjectTypeFunction (copy), IsInterfaceTypeFunction (copy), IsInputObjectTypeFunction (copy)
	local NamedType = GetNamedTypeFunction(Type)
	
	if not NewResult:has(NamedType) then
		NewResult:add(NamedType)
		
		if IsUnionTypeFunction(NamedType) then
			for _, Type1 in ipairs(NamedType:getTypes()) do
				Callback(Type1, NewResult)
			end
			return NewResult
		elseif IsObjectTypeFunction(NamedType) or IsInterfaceTypeFunction(NamedType) then
			for _, Interface in ipairs(NamedType:getInterfaces()) do
				Callback(Interface, NewResult)
			end
			for _, Value in ipairs(NamedType:getFields():values()) do
				Callback(Value.type, NewResult)
				
				for _, Arg in ipairs(Value.args) do
					Callback(Arg.type, NewResult)
				end
			end
			return NewResult
		elseif IsInputObjectTypeFunction(NamedType) then
			for _, Value1 in ipairs(NamedType:getFields():values()) do
				Callback(Value1.type, NewResult)
			end
		end
	end
	return NewResult
end

return {
	isSchema = isSchema,
	assertSchema = assertSchema,
	GraphQLSchema = Module
}