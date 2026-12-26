-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local Rodux = require(script:FindFirstAncestor("PYMKCarousel").dependencies).Rodux

return function(p1, p2)
	-- upvalues: Rodux (copy)
	return Rodux.Store.new(p2 or function(p3)
		return p3
	end, p1 or {}, { Rodux.thunkMiddleware })
end