-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local TModule = require(script.Parent.Parent.Parent.Parent.t)

return function(A: number): number
	-- upvalues: TModule (copy)
	assert(TModule.number(A))
	
	return if A < 360 then 12 elseif A < 600 then 24 else 48
end