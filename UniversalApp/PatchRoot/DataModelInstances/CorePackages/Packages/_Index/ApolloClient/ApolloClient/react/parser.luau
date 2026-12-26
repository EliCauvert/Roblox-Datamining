-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.4ms ]]

local Parent = script.Parent.Parent
local Parent1 = Parent.Parent
local LuauPolyfillModule = require(Parent1.LuauPolyfill)
local Array = LuauPolyfillModule.Array
local Boolean = LuauPolyfillModule.Boolean
local _ = require(Parent1.GraphQL)
local InvariantFunction = require(Parent.jsutils.invariant).invariant
local Map = LuauPolyfillModule.Map
local DocumentType = { Query = 0, Mutation = 1, Subscription = 2 }
local NewMap = Map.new(nil)

return {
	DocumentType = DocumentType,
	operationName = function(Mutation): string
		-- upvalues: DocumentType (copy)
		local v1: string? = nil
		
		if Mutation == DocumentType.Query then
			v1 = "Query"
			
			return v1
		end
		if Mutation == DocumentType.Mutation then
			v1 = "Mutation"
			
			return v1
		end
		if Mutation == DocumentType.Subscription then
			v1 = "Subscription"
		end
		return v1
	end,
	parser = function(p1)
		-- upvalues: NewMap (copy), InvariantFunction (copy), Boolean (copy), Array (copy), DocumentType (copy)
		local GetResult = NewMap:get(p1)
		
		if GetResult == nil then
			InvariantFunction(Boolean.toJSBoolean(p1) and Boolean.toJSBoolean(p1.kind), ("Argument of %s passed to parser was not a valid GraphQL "):format((tostring(p1))) .. "DocumentNode. You may need to use 'graphql-tag' or another method " .. "to convert your operation into a document")
			local FilterResult = Array.filter(p1.definitions, function(p2): boolean
				return p2.kind == "FragmentDefinition"
			end)
			local FilterResult1 = Array.filter(p1.definitions, function(p2): boolean
				return p2.kind == "OperationDefinition" and p2.operation == "query"
			end)
			local FilterResult2 = Array.filter(p1.definitions, function(p2): boolean
				return p2.kind == "OperationDefinition" and p2.operation == "mutation"
			end)
			local FilterResult3 = Array.filter(p1.definitions, function(p2): boolean
				return p2.kind == "OperationDefinition" and p2.operation == "subscription"
			end)
			InvariantFunction(#FilterResult == 0 or (#FilterResult1 ~= 0 or #FilterResult2 ~= 0 or #FilterResult3 ~= 0), "Passing only a fragment to 'graphql' is not yet supported. You must include a query, subscription or mutation as well")
			InvariantFunction(#FilterResult1 + #FilterResult2 + #FilterResult3 <= 1, "react-apollo only supports a query, subscription, or a mutation per HOC. " .. ("%s had %s queries, %s "):format(tostring(p1), tostring(#FilterResult1), (tostring(#FilterResult3))) .. ("subscriptions and %s mutations. "):format((tostring(#FilterResult2))) .. "You can use 'compose' to join multiple operation types to a component")
			local Subscription = if #FilterResult1 == 0 and #FilterResult2 == 0 then DocumentType.Subscription elseif #FilterResult1 == 0 then DocumentType.Mutation else DocumentType.Query
			local FilterResult4 = if #FilterResult1 > 0 then FilterResult1 elseif #FilterResult2 > 0 then FilterResult2 else FilterResult3
			InvariantFunction(#FilterResult4 == 1, ("react-apollo only supports one definition per HOC. %s had "):format((tostring(p1))) .. ("%s definitions. "):format((tostring(#FilterResult4))) .. "You can use 'compose' to join multiple operation types to a component")
			local FilterResultEntry = FilterResult4[1]
			local Data = {
				name = if FilterResultEntry.name and FilterResultEntry.name.kind == "Name" then FilterResultEntry.name.value else "data",
				type = Subscription,
				variables = FilterResultEntry.variableDefinitions and FilterResultEntry.variableDefinitions or {}
			}
			NewMap:set(p1, Data)
			
			return Data
		else
			return GetResult
		end
	end
}