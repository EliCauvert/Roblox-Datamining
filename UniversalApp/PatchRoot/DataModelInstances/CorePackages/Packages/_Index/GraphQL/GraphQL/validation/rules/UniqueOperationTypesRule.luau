-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.1ms ]]

local GraphQLError = require(script.Parent.Parent.Parent.error.GraphQLError).GraphQLError

return {
	UniqueOperationTypesRule = function(p1)
		-- upvalues: GraphQLError (copy)
		local Schema = p1:getSchema()
		local T = {}
		local Data = Schema and {
			query = Schema:getQueryType(),
			mutation = Schema:getMutationType(),
			subscription = Schema:getSubscriptionType()
		} or {}
		
		local function checkOperationTypes(_, p2): boolean
			-- upvalues: T (copy), Data (copy), p1 (copy), GraphQLError (upval)
			for _, Value in ipairs(p2.operationTypes or {}) do
				local Operation = Value.operation
				local Entry = T[Operation]
				
				if Data[Operation] then
					p1:reportError(GraphQLError.new(("Type for %s already defined in the schema. It cannot be redefined."):format(Operation), Value))
				elseif Entry then
					p1:reportError(GraphQLError.new(("There can be only one %s type in schema."):format(Operation), { Entry, Value }))
				else
					T[Operation] = Value
				end
			end
			return false
		end
		
		return {
			SchemaDefinition = checkOperationTypes,
			SchemaExtension = checkOperationTypes
		}
	end
}