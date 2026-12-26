-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.3ms ]]

local Parent = script.Parent.Parent
local LuauPolyfillModule = require(Parent.LuauPolyfill)
local Boolean = LuauPolyfillModule.Boolean
local Object = LuauPolyfillModule.Object
local GraphQLModule = require(Parent.GraphQL)
local GraphQLSchema = GraphQLModule.GraphQLSchema
local IsNamedTypeFunction = GraphQLModule.isNamedType
local IsDirectiveFunction = GraphQLModule.isDirective
local GetObjectTypeFromTypeMapFunction = require(script.Parent.getObjectTypeFromTypeMap).getObjectTypeFromTypeMap
local RewireTypesFunction = require(script.Parent.rewire).rewireTypes
local Map = LuauPolyfillModule.Map

return {
	addTypes = function(p1, List)
		-- upvalues: Map (copy), Boolean (copy), IsNamedTypeFunction (copy), IsDirectiveFunction (copy), RewireTypesFunction (copy), Object (copy), GraphQLSchema (copy), GetObjectTypeFromTypeMapFunction (copy)
		local Config = p1:toConfig()
		local NewMap = Map.new()
		
		for _, Type in Config.types do
			NewMap:set(Type.name, Type)
		end
		local T = {}
		
		for _, Directive in Config.directives do
			T[tostring(Directive.name)] = Directive
		end
		for _, Value in List do
			if Boolean.toJSBoolean(IsNamedTypeFunction(Value)) then
				NewMap:set(Value.name, Value)
			elseif Boolean.toJSBoolean(IsDirectiveFunction(Value)) then
				T[Value.name] = Value
			end
		end
		local RewireTypesResult = RewireTypesFunction(NewMap, (Object.values(T)))
		local TypeMap = RewireTypesResult.typeMap
		
		return GraphQLSchema.new(Object.assign({}, Config, {
			query = GetObjectTypeFromTypeMapFunction(TypeMap, p1:getQueryType()),
			mutation = GetObjectTypeFromTypeMapFunction(TypeMap, p1:getMutationType()),
			subscription = GetObjectTypeFromTypeMapFunction(TypeMap, p1:getSubscriptionType()),
			types = TypeMap:values(),
			directives = RewireTypesResult.directives
		}))
	end
}