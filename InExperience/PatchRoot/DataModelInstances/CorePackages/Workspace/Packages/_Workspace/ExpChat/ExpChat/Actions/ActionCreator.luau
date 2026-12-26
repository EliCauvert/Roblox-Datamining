-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local CryoModule = require(script:FindFirstAncestor("ExpChat").Parent.Cryo)

return function(p1, Callback)
	-- upvalues: CryoModule (copy)
	return function(...)
		-- upvalues: p1 (copy), Callback (copy), CryoModule (upval)
		return (CryoModule.Dictionary.union(Callback(...), { type = p1 }))
	end
end