-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local TypeRobloxModule = require(script.Parent.Parent["Type.roblox"])
local Module = {}
local Metatable = {
	__tostring = function(p1): string
		return string.format("RoactHostChangeEvent(%s)", p1.name)
	end
}
setmetatable(Module, {
	__index = function(_, Name)
		-- upvalues: TypeRobloxModule (copy), Metatable (copy), Module (copy)
		local Map = {
			[TypeRobloxModule] = TypeRobloxModule.HostChangeEvent,
			name = Name
		}
		setmetatable(Map, Metatable)
		Module[Name] = Map
		
		return Map
	end
})

return Module