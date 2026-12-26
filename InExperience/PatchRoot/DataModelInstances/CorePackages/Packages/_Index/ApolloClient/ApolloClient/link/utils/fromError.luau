-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local Observable = require(script.Parent.Parent.Parent.utilities).Observable

return {
	fromError = function(p1)
		-- upvalues: Observable (copy)
		return Observable.new(function(p2)
			-- upvalues: p1 (copy)
			p2:error(p1)
		end)
	end
}