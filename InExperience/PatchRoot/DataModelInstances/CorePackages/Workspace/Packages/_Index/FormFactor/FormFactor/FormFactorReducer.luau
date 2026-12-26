-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local FormFactorModule = require(script.Parent.FormFactor)
local SetFormFactorModule = require(script.Parent.SetFormFactor)

return function(p1, p2)
	-- upvalues: FormFactorModule (copy), SetFormFactorModule (copy)
	local p3 = p1 or FormFactorModule.UNKNOWN
	
	return if p2.type == SetFormFactorModule.name then p2.formFactor else p3
end