-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.2ms ]]

local SymbolsModule = require(script.Parent.symbols)
local Module = {}
Module.__index = Module
local T = {}
setmetatable(T, { __mode = "kv" })

function Module.new(Callback)
	-- upvalues: SymbolsModule (copy), Module (copy), T (copy)
	local Map = { [SymbolsModule.Calls] = {} }
	setmetatable(Map, Module)
	
	local function Inner(...)
		-- upvalues: Callback (copy), Map (copy), SymbolsModule (upval)
		local Data = {
			args = table.pack(...),
			result = table.pack(Callback(...))
		}
		table.insert(Map[SymbolsModule.Calls], Data)
		
		return table.unpack(Data.result)
	end
	
	Map.inner = Inner
	T[Inner] = Map
	
	return Map, Inner
end

function Module.lookup(p1)
	-- upvalues: T (copy)
	return T[p1]
end

return Module