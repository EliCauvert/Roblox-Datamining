-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local SymbolModule = require(script.Symbol)
local Meta = setmetatable({}, {
	__call = function(_, p1)
		-- upvalues: SymbolModule (copy)
		return SymbolModule.new(p1)
	end
})
Meta.for_ = require(script["Registry.global"]).getOrInit

return Meta