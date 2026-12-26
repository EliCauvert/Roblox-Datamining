-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 6.1ms ]]

local SymbolsModule = require(script.Parent.symbols)
local SpyModule = require(script.Parent.Spy)
local SetReturnValueModule = require(script.Parent.setReturnValue)
local SetSideEffectModule = require(script.Parent.setSideEffect)

local function isKeyInSpec(p1, ReturnValue) --[[ Line: 8 | Recovered 2 calls inlined by the compiler ]]
	-- upvalues: SymbolsModule (copy)
	local v1 = p1[SymbolsModule.Spec]
	
	if v1 then
		local Success, Result = pcall(function()
			-- upvalues: v1 (copy), ReturnValue (copy)
			return v1[ReturnValue]
		end)
		
		return Success and Result
	else
		return true
	end
end

local Module = { is = require(script.Parent.isAMagicMock) }

local function isTuple(p1): boolean?
	-- upvalues: SymbolsModule (copy), Module (copy)
	if type(p1) ~= "table" or not p1[SymbolsModule.isTuple] then return end
	return not Module.is(p1)
end

local function getReturnValue(p1, ...)
	-- upvalues: SymbolsModule (copy), SpyModule (copy), Module (copy)
	if p1[SymbolsModule.ReturnValue] then
		return p1[SymbolsModule.ReturnValue]
	end
	local v1 = p1[SymbolsModule.SideEffect]
	
	if v1 then
		v1.calls += 1
		
		if type(v1.value) == "function" or SpyModule.is(v1.value) then
			return { v1.value(...) }
		end
		if type(v1.value) == "table" then
			local Calls = v1.calls
			local Value = v1.value
			local Inverted = if type(Value) == "table" and Value[SymbolsModule.isTuple] then not Module.is(Value) else nil
			local Value1 = if Inverted then v1.value.values[Calls] else v1.value[Calls]
			
			if Value1 then
				return { Value1 }
			end
			error("MagicMock Error: SideEffect iteration reached")
		else
			error("MagicMock Error: Invalid SideEffect")
		end
	end
	return nil
end

local function operation(p1)
	-- upvalues: SymbolsModule (copy), Module (copy)
	return function(p2, p3)
		-- upvalues: p1 (copy), SymbolsModule (upval), Module (upval)
		local Meta = nil
		local Formatted = nil
		if type(p2) == "string" or not getmetatable(p2) then
			Meta = getmetatable(p3)
			Formatted = string.format("__r_%s()", p1)
		else
			Meta = getmetatable(p2)
			Formatted = string.format("__%s()", p1)
		end
		local Entry = Meta[SymbolsModule.Operations][Formatted]
		
		if Entry == nil then
			local NewModule = Module.new({ name = Meta[SymbolsModule.Name] .. "." .. Formatted })
			Meta[SymbolsModule.Operations][Formatted] = NewModule
			
			return NewModule
		else
			return Entry
		end
	end
end

local Str = "add"

local function v9(p1, p2)
	-- upvalues: Str (copy), SymbolsModule (copy), Module (copy)
	local Meta = nil
	local Formatted = nil
	if type(p1) == "string" or not getmetatable(p1) then
		Meta = getmetatable(p2)
		Formatted = string.format("__r_%s()", Str)
	else
		Meta = getmetatable(p1)
		Formatted = string.format("__%s()", Str)
	end
	local Entry = Meta[SymbolsModule.Operations][Formatted]
	
	if Entry == nil then
		local NewModule = Module.new({ name = Meta[SymbolsModule.Name] .. "." .. Formatted })
		Meta[SymbolsModule.Operations][Formatted] = NewModule
		
		return NewModule
	else
		return Entry
	end
end

local Str1 = "sub"

local function v11(p1, p2)
	-- upvalues: Str1 (copy), SymbolsModule (copy), Module (copy)
	local Meta = nil
	local Formatted = nil
	if type(p1) == "string" or not getmetatable(p1) then
		Meta = getmetatable(p2)
		Formatted = string.format("__r_%s()", Str1)
	else
		Meta = getmetatable(p1)
		Formatted = string.format("__%s()", Str1)
	end
	local Entry = Meta[SymbolsModule.Operations][Formatted]
	
	if Entry == nil then
		local NewModule = Module.new({ name = Meta[SymbolsModule.Name] .. "." .. Formatted })
		Meta[SymbolsModule.Operations][Formatted] = NewModule
		
		return NewModule
	else
		return Entry
	end
end

local Str2 = "div"

local function v13(p1, p2)
	-- upvalues: Str2 (copy), SymbolsModule (copy), Module (copy)
	local Meta = nil
	local Formatted = nil
	if type(p1) == "string" or not getmetatable(p1) then
		Meta = getmetatable(p2)
		Formatted = string.format("__r_%s()", Str2)
	else
		Meta = getmetatable(p1)
		Formatted = string.format("__%s()", Str2)
	end
	local Entry = Meta[SymbolsModule.Operations][Formatted]
	
	if Entry == nil then
		local NewModule = Module.new({ name = Meta[SymbolsModule.Name] .. "." .. Formatted })
		Meta[SymbolsModule.Operations][Formatted] = NewModule
		
		return NewModule
	else
		return Entry
	end
end

local Str3 = "mul"

local function v15(p1, p2)
	-- upvalues: Str3 (copy), SymbolsModule (copy), Module (copy)
	local Meta = nil
	local Formatted = nil
	if type(p1) == "string" or not getmetatable(p1) then
		Meta = getmetatable(p2)
		Formatted = string.format("__r_%s()", Str3)
	else
		Meta = getmetatable(p1)
		Formatted = string.format("__%s()", Str3)
	end
	local Entry = Meta[SymbolsModule.Operations][Formatted]
	
	if Entry == nil then
		local NewModule = Module.new({ name = Meta[SymbolsModule.Name] .. "." .. Formatted })
		Meta[SymbolsModule.Operations][Formatted] = NewModule
		
		return NewModule
	else
		return Entry
	end
end

local Str4 = "mod"

local function v17(p1, p2)
	-- upvalues: Str4 (copy), SymbolsModule (copy), Module (copy)
	local Meta = nil
	local Formatted = nil
	if type(p1) == "string" or not getmetatable(p1) then
		Meta = getmetatable(p2)
		Formatted = string.format("__r_%s()", Str4)
	else
		Meta = getmetatable(p1)
		Formatted = string.format("__%s()", Str4)
	end
	local Entry = Meta[SymbolsModule.Operations][Formatted]
	
	if Entry == nil then
		local NewModule = Module.new({ name = Meta[SymbolsModule.Name] .. "." .. Formatted })
		Meta[SymbolsModule.Operations][Formatted] = NewModule
		
		return NewModule
	else
		return Entry
	end
end

local Str5 = "pow"

local function v19(p1, p2)
	-- upvalues: Str5 (copy), SymbolsModule (copy), Module (copy)
	local Meta = nil
	local Formatted = nil
	if type(p1) == "string" or not getmetatable(p1) then
		Meta = getmetatable(p2)
		Formatted = string.format("__r_%s()", Str5)
	else
		Meta = getmetatable(p1)
		Formatted = string.format("__%s()", Str5)
	end
	local Entry = Meta[SymbolsModule.Operations][Formatted]
	
	if Entry == nil then
		local NewModule = Module.new({ name = Meta[SymbolsModule.Name] .. "." .. Formatted })
		Meta[SymbolsModule.Operations][Formatted] = NewModule
		
		return NewModule
	else
		return Entry
	end
end

local Str6 = "neg"

local function v21(p1, p2)
	-- upvalues: Str6 (copy), SymbolsModule (copy), Module (copy)
	local Meta = nil
	local Formatted = nil
	if type(p1) == "string" or not getmetatable(p1) then
		Meta = getmetatable(p2)
		Formatted = string.format("__r_%s()", Str6)
	else
		Meta = getmetatable(p1)
		Formatted = string.format("__%s()", Str6)
	end
	local Entry = Meta[SymbolsModule.Operations][Formatted]
	
	if Entry == nil then
		local NewModule = Module.new({ name = Meta[SymbolsModule.Name] .. "." .. Formatted })
		Meta[SymbolsModule.Operations][Formatted] = NewModule
		
		return NewModule
	else
		return Entry
	end
end

local Str7 = "concat"
local Metatable = {
	__tostring = function(p1): string
		-- upvalues: SymbolsModule (copy)
		local Meta = getmetatable(p1)
		local List = { "id=" .. Meta[SymbolsModule.Address] }
		local Entry = Meta[SymbolsModule.Name]
		
		if Entry ~= nil and Entry ~= "mock" then
			table.insert(List, "name=" .. Entry)
		end
		return "<MagicMock " .. table.concat(List, " ") .. ">"
	end,
	__index = function(p1, p2)
		-- upvalues: SymbolsModule (copy), Module (copy), isKeyInSpec (copy)
		local Meta = getmetatable(p1)
		local IsKeyInSpec = isKeyInSpec(Meta, p2)
		if not IsKeyInSpec then
			error(string.format("MagicMock Error: Cannot index key %q since it is out of spec.", (tostring(p2))))
		end
		local Entry = Meta[SymbolsModule.Children][p2]
		
		if Entry == nil then
			Entry = Module.new({ name = Meta[SymbolsModule.Name] .. "." .. tostring(p2) })
			Meta[SymbolsModule.Children][p2] = Entry
			
			return Entry
		else
			return if Entry == SymbolsModule.None then nil else Entry
		end
	end,
	__newindex = function(p1, ReturnValue, NoneFunction)
		-- upvalues: SymbolsModule (copy), SpyModule (copy), isKeyInSpec (copy)
		local Meta = getmetatable(p1)
		local IsKeyInSpec = isKeyInSpec(Meta, ReturnValue)
		if not IsKeyInSpec then
			error(string.format("MagicMock Error: Cannot write key %q since it is out of spec", (tostring(ReturnValue))))
		end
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
		-- upvalues: getReturnValue (copy), Module (copy), SymbolsModule (copy)
		local Meta = getmetatable(p1)
		local Data = {
			args = table.pack(...),
			result = getReturnValue(Meta, ...)
		}
		
		if Data.result == nil then
			Data.result = {
				Module.new({ name = Meta[SymbolsModule.Name] .. "()" }),
				n = 1
			}
			Meta[SymbolsModule.ReturnValue] = Data.result
		elseif Data.result == SymbolsModule.None then
			Data.result = { n = 1 }
		else
			local Entry = Data.result[1]
			
			if if type(Entry) == "table" and Entry[SymbolsModule.isTuple] then not Module.is(Entry) else nil then
				Data.result = Data.result[1].values
			end
		end
		table.insert(Meta[SymbolsModule.Calls], Data)
		
		return table.unpack(Data.result)
	end,
	__add = v9,
	__sub = v11,
	__div = v13,
	__mul = v15,
	__mod = v17,
	__pow = v19,
	__unm = v21,
	__concat = function(p1, p2)
		-- upvalues: Str7 (copy), SymbolsModule (copy), Module (copy)
		local Meta = nil
		local Formatted = nil
		if type(p1) == "string" or not getmetatable(p1) then
			Meta = getmetatable(p2)
			Formatted = string.format("__r_%s()", Str7)
		else
			Meta = getmetatable(p1)
			Formatted = string.format("__%s()", Str7)
		end
		local Entry = Meta[SymbolsModule.Operations][Formatted]
		
		if Entry == nil then
			local NewModule = Module.new({ name = Meta[SymbolsModule.Name] .. "." .. Formatted })
			Meta[SymbolsModule.Operations][Formatted] = NewModule
			
			return NewModule
		else
			return Entry
		end
	end
}

function Module.new(None)
	-- upvalues: SymbolsModule (copy), Metatable (copy), SetReturnValueModule (copy), SetSideEffectModule (copy)
	local None1 = None or {}
	
	local function getName() --[[ Line: 179 | Recovered 1 call inlined by the compiler ]]
		-- upvalues: None1 (ref)
		return if None1.name then None1.name elseif None1.spec then tostring(None1.spec) else "mock"
	end
	
	local T = {}
	local Map = {
		[SymbolsModule.isMagicMock] = true,
		[SymbolsModule.Address] = tostring(T),
		[SymbolsModule.Name] = getName(),
		[SymbolsModule.Operations] = {},
		[SymbolsModule.Calls] = {},
		[SymbolsModule.Children] = {},
		[SymbolsModule.Spec] = None1.spec or nil,
		[SymbolsModule.ReturnValue] = nil,
		[SymbolsModule.SideEffect] = nil
	}
	
	for i, Value in pairs(Metatable) do
		Map[i] = Value
	end
	local Meta = setmetatable(T, Map)
	
	if None1.returnValue then
		SetReturnValueModule(Meta, None1.returnValue)
	end
	if None1.sideEffect then
		SetSideEffectModule(Meta, None1.sideEffect)
	end
	return Meta
end

function Module.is(p1): boolean
	-- upvalues: SymbolsModule (copy)
	local Meta = getmetatable(p1)
	
	return if Meta then Meta[SymbolsModule.isMagicMock] ~= nil else false
end

return Module