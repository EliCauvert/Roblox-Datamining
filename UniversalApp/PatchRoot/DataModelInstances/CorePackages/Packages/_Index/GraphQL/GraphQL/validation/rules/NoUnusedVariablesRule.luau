-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.4ms ]]

local GraphQLError = require(script.Parent.Parent.Parent.error.GraphQLError).GraphQLError

return {
	NoUnusedVariablesRule = function(p1)
		-- upvalues: GraphQLError (copy)
		local List = {}
		
		return {
			OperationDefinition = {
				enter = function()
					-- upvalues: List (ref)
					List = {}
				end,
				leave = function(_, p2)
					-- upvalues: p1 (copy), List (ref), GraphQLError (upval)
					local T = {}
					
					for _, RecursiveVariableUsage in ipairs((p1:getRecursiveVariableUsages(p2))) do
						T[RecursiveVariableUsage.node.name.value] = true
					end
					for _, Value1 in ipairs(List) do
						local Value = Value1.variable.name.value
						
						if T[Value] ~= true then
							p1:reportError(GraphQLError.new(p2.name and ("Variable \"$%s\" is never used in operation \"%s\"."):format(Value, p2.name.value) or ("Variable \"$%s\" is never used."):format(Value), Value1))
						end
					end
				end
			},
			VariableDefinition = function(_, p3)
				-- upvalues: List (ref)
				table.insert(List, p3)
			end
		}
	end
}