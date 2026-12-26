-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.9ms ]]

local SymbolsModule = require(script.Parent.symbols)
local SpyModule = require(script.Parent.Spy)
local Module = {}
local Metatable = {
	__index = function(p1, p2)
		-- upvalues: SymbolsModule (copy), Module (copy)
		local Meta = getmetatable(p1)
		local Entry = Meta[SymbolsModule.Children][p2]
		
		if Entry == nil then
			Entry = Module.new()
			Meta[SymbolsModule.Children][p2] = Entry
			
			return Entry
		else
			return if Entry == SymbolsModule.None then nil else Entry
		end
	end,
	__newindex = function(p1, ReturnValue, NoneFunction)
		-- upvalues: SpyModule (copy), SymbolsModule (copy)
		local Meta = getmetatable(p1)
		
		if type(NoneFunction) == "function" then
			local _, NewSpy2 = SpyModule.new(NoneFunction)
			NoneFunction = NewSpy2
		elseif NoneFunction == nil then
			NoneFunction = SymbolsModule.None
		end
		if ReturnValue == SymbolsModule.ReturnValue then
			Meta[SymbolsModule.ReturnValue] = { NoneFunction, n = 1 }
		else
			Meta[SymbolsModule.Children][ReturnValue] = NoneFunction
		end
	end,
	__call = function(p1, ...)
		-- upvalues: SymbolsModule (copy), Module (copy)
		local Meta = getmetatable(p1)
		local Data = {
			args = table.pack(...),
			result = Meta[SymbolsModule.ReturnValue]
		}
		
		if Data.result == nil then
			Data.result = { Module.new(), n = 1 }
			Meta[SymbolsModule.ReturnValue] = Data.result
		elseif Data.result == SymbolsModule.None then
			Data.result = { n = 1 }
		end
		table.insert(Meta[SymbolsModule.Calls], Data)
		
		return table.unpack(Data.result)
	end
}

function Module.new(None)
	-- upvalues: SymbolsModule (copy), Metatable (copy)
	local Map = {
		[SymbolsModule.Calls] = {},
		[SymbolsModule.Children] = {},
		[SymbolsModule.Lock] = None,
		[SymbolsModule.ReturnValue] = nil
	}
	
	for i, Value in pairs(Metatable) do
		Map[i] = Value
	end
	return (setmetatable({}, Map))
end

return Module