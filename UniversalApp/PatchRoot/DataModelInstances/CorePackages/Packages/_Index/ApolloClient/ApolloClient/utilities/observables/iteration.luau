-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local Array = require(script.Parent.Parent.Parent.Parent.LuauPolyfill).Array
local _ = require(script.Parent.Observable)

return {
	iterateObserversSafely = function(p1, p2, p3)
		-- upvalues: Array (copy)
		local List = {}
		p1:forEach(function(p4)
			-- upvalues: p2 (copy), List (copy)
			if p4[p2] ~= nil then
				table.insert(List, p4)
			end
		end)
		Array.forEach(List, function(p4)
			-- upvalues: p2 (copy), p3 (copy)
			p4[p2](p4, p3)
		end)
	end
}