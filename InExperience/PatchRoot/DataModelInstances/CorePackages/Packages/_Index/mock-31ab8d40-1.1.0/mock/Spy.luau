-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.5ms ]]

local SymbolsModule = require(script.Parent.symbols)
local IsAMagicMockModule = require(script.Parent.isAMagicMock)
local Module = {}
Module.__index = Module

function Module:__call(...)
	return self.inner(...)
end

local T = {}
setmetatable(T, { __mode = "kv" })

function Module.new(Callback)
	-- upvalues: SymbolsModule (copy), Module (copy), T (copy)
	local Map = { [SymbolsModule.isSpy] = true, [SymbolsModule.Calls] = {} }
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

function Module:is(): boolean
	-- upvalues: IsAMagicMockModule (copy), SymbolsModule (copy)
	return not IsAMagicMockModule(self) and (type(self) == "table" and self[SymbolsModule.isSpy] ~= nil)
end

return Module