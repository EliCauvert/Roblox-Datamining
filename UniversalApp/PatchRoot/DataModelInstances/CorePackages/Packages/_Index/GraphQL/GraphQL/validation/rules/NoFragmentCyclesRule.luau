-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.8ms ]]

local Parent = script.Parent.Parent.Parent
local Array = require(Parent.Parent.LuauPolyfill).Array
local GraphQLError = require(Parent.error.GraphQLError).GraphQLError

return {
	NoFragmentCyclesRule = function(p1)
		-- upvalues: Array (copy), GraphQLError (copy)
		local T = {}
		local List = {}
		local T1 = {}
		
		local function detectCycleRecursive(Fragment)
			-- upvalues: T (copy), p1 (copy), T1 (copy), List (copy), detectCycleRecursive (copy), Array (upval), GraphQLError (upval)
			if T[Fragment.name.value] then return end
			local Value = Fragment.name.value
			T[Value] = true
			local FragmentSpreads = p1:getFragmentSpreads(Fragment.selectionSet)
			
			if #FragmentSpreads == 0 then return end
			T1[Value] = #List
			
			for _, FragmentSpread in ipairs(FragmentSpreads) do
				local Value1 = FragmentSpread.name.value
				local Entry: number = T1[Value1]
				table.insert(List, FragmentSpread)
				
				if Entry == nil then
					local Fragment1 = p1:getFragment(Value1)
					
					if Fragment1 then
						detectCycleRecursive(Fragment1)
					end
				else
					local SliceResult = Array.slice(List, Entry + 1)
					local Joined = table.concat(Array.map(Array.slice(SliceResult, 1, #SliceResult), function(p2): string
						return "\"" .. p2.name.value .. "\""
					end), ", ")
					p1:reportError(GraphQLError.new(("Cannot spread fragment \"%s\" within itself"):format(Value1) .. (if Joined == "" then "." else (" via %s."):format(Joined) or "."), SliceResult))
				end
				table.remove(List)
			end
			T1[Value] = nil
		end
		
		return {
			OperationDefinition = function(): boolean
				return false
			end,
			FragmentDefinition = function(_, p2): boolean
				-- upvalues: detectCycleRecursive (copy)
				detectCycleRecursive(p2)
				
				return false
			end
		}
	end
}