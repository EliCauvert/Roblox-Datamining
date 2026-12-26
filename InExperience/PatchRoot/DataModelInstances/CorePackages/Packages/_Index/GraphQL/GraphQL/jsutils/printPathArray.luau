-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local _ = require(script.Parent.Parent.Parent.LuauPolyfill)

return {
	printPathArray = function(p1): string
		local List = {}
		
		for i = 1, #p1 do
			local v1 = p1[i]
			List[i] = typeof(v1) == "number" and "[" .. tostring(v1) .. "]" or "." .. v1
		end
		return table.concat(List, "")
	end
}