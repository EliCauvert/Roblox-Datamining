-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local _ = require(script.Parent.Parent.Types)

return function(p1, Callback)
	return function(p2)
		-- upvalues: p1 (copy), Callback (copy)
		if p1 then
			p1:info(Callback(p2))
		end
		return p2
	end
end