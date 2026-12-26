-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local _ = require(script:FindFirstAncestor("Foundation").Components.Types)

return function(List): string
	if typeof(List) == "number" then
		return `col-{List}`
	end
	local List1 = {}
	
	for i, Value in List do
		if typeof(Value) == "number" then
			table.insert(List1, `{i}-col-{Value}`)
		end
	end
	return table.concat(List1, " ")
end