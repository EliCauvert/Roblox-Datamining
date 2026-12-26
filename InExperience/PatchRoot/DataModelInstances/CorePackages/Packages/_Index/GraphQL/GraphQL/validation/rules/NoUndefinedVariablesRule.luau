-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.4ms ]]

local GraphQLError = require(script.Parent.Parent.Parent.error.GraphQLError).GraphQLError

return {
	NoUndefinedVariablesRule = function(p1)
		-- upvalues: GraphQLError (copy)
		local T = {}
		
		return {
			OperationDefinition = {
				enter = function()
					-- upvalues: T (ref)
					T = {}
				end,
				leave = function(_, p2)
					-- upvalues: p1 (copy), T (ref), GraphQLError (upval)
					for _, RecursiveVariableUsage in ipairs((p1:getRecursiveVariableUsages(p2))) do
						local Node = RecursiveVariableUsage.node
						local Value = Node.name.value
						
						if T[Value] ~= true then
							p1:reportError(GraphQLError.new(p2.name and ("Variable \"$%s\" is not defined by operation \"%s\"."):format(Value, p2.name.value) or ("Variable \"$%s\" is not defined."):format(Value), { Node, p2 }))
						end
					end
				end
			},
			VariableDefinition = function(_, p3)
				-- upvalues: T (ref)
				T[p3.variable.name.value] = true
			end
		}
	end
}