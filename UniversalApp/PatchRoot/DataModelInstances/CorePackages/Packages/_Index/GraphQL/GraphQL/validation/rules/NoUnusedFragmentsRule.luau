-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.1ms ]]

local GraphQLError = require(script.Parent.Parent.Parent.error.GraphQLError).GraphQLError

return {
	NoUnusedFragmentsRule = function(p1)
		-- upvalues: GraphQLError (copy)
		local List = {}
		local List1 = {}
		
		return {
			OperationDefinition = function(_, p2): boolean
				-- upvalues: List (copy)
				table.insert(List, p2)
				
				return false
			end,
			FragmentDefinition = function(_, p2): boolean
				-- upvalues: List1 (copy)
				table.insert(List1, p2)
				
				return false
			end,
			Document = {
				leave = function()
					-- upvalues: List (copy), p1 (copy), List1 (copy), GraphQLError (upval)
					local T = {}
					
					for _, Value in ipairs(List) do
						for _, RecursivelyReferencedFragment in ipairs(p1:getRecursivelyReferencedFragments(Value)) do
							T[RecursivelyReferencedFragment.name.value] = true
						end
					end
					for _, Value2 in ipairs(List1) do
						local Value1 = Value2.name.value
						
						if T[Value1] ~= true then
							p1:reportError(GraphQLError.new(("Fragment \"%s\" is never used."):format(Value1), Value2))
						end
					end
				end
			}
		}
	end
}