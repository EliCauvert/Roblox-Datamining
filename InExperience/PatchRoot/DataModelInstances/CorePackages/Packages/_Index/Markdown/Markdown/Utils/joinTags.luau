-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local ForEachArgsFunction = require(script:FindFirstAncestor("Markdown").Parent.Dash).forEachArgs
local ConcatFunction = table.concat

return function(...)
	-- upvalues: ForEachArgsFunction (copy), ConcatFunction (copy)
	local List = {}
	ForEachArgsFunction(function(List1)
		-- upvalues: List (copy)
		if typeof(List1) == "string" then
			table.insert(List, List1)
			
			return
		end
		if typeof(List1) == "table" then
			for i, Value in List1 do
				if Value then
					table.insert(List, i)
				end
			end
		end
	end, ...)
	
	return ConcatFunction(List, " ")
end