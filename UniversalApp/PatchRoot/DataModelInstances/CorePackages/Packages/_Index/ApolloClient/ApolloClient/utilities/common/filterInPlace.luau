-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local Array = require(script.Parent.Parent.Parent.Parent.LuauPolyfill).Array

return {
	filterInPlace = function(p1, Callback, p2)
		-- upvalues: Array (copy)
		local Index = 1
		Array.forEach(p1, function(p3, p4)
			-- upvalues: Callback (copy), p1 (copy), Index (ref)
			if Callback(p3, p4, p1) then
				p1[Index] = p3
				Index += 1
			end
		end, p2)
		p1[Index] = nil
		
		return p1
	end
}