-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local SymbolRobloxModule = require(script.Parent["Symbol.roblox"])
local Proxy = newproxy(true)
local NamedResults = {}

local function addType(Key) --[[ Line: 32 | Recovered 2 calls inlined by the compiler ]]
	-- upvalues: NamedResults (copy), SymbolRobloxModule (copy)
	NamedResults[Key] = SymbolRobloxModule.named("Roact" .. Key)
end

addType("HostChangeEvent")
addType("HostEvent")

function NamedResults.of(p1)
	-- upvalues: Proxy (copy)
	return if typeof(p1) == "table" then p1[Proxy] else nil
end

getmetatable(Proxy).__index = NamedResults

getmetatable(Proxy).__tostring = function(): string
	return "RoactType"
end

return Proxy