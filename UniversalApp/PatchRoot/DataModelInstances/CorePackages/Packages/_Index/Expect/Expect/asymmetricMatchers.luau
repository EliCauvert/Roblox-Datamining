local Parent = script.Parent
local Parent1 = Parent.Parent
local LuauPolyfillModule = require(Parent1.LuauPolyfill)
local Array = LuauPolyfillModule.Array
local Boolean = LuauPolyfillModule.Boolean
local Error1 = LuauPolyfillModule.Error
local Object = LuauPolyfillModule.Object
local SymbolModule = require(Parent1.Symbol)
local InstanceofFunction = LuauPolyfillModule.instanceof
local _ = require(Parent1.RegExp)
local GetTypeFunction = require(Parent1.JestGetType).getType
local PluralizeFunction = require(Parent1.JestUtil).pluralize
local JasmineUtilsModule = require(Parent.jasmineUtils)
local EqualsFunction = JasmineUtilsModule.equals
local HasPropertyFunction = JasmineUtilsModule.hasProperty
local IsAFunction = JasmineUtilsModule.isA
local IsUndefinedFunction = JasmineUtilsModule.isUndefined
local GetStateFunction = require(Parent.jestMatchersObject_extracted).getState
local _ = require(Parent.types)
local UtilsModule = require(Parent.utils)
local FreezeResult = Object.freeze(Object.assign({}, {}, {
	iterableEquality = UtilsModule.iterableEquality,
	subsetEquality = UtilsModule.subsetEquality
}))
local Module = {}
Module.__index = Module

function Module.new(Sample, p1)
	-- upvalues: SymbolModule (copy), Module (copy)
	local P1 = p1 ~= nil and p1
	local config = {
		sample = Sample,
		inverse = P1 ~= nil and P1,
		["$$typeof"] = SymbolModule.for_("jest.asymmetricMatcher")
	}
	setmetatable(config, Module)
	
	return config
end

function Module:getMatcherContext()
	-- upvalues: Object (copy), GetStateFunction (copy), EqualsFunction (copy), FreezeResult (copy)
	return Object.assign({}, GetStateFunction(), {
		equals = EqualsFunction,
		isNot = self.inverse,
		utils = FreezeResult
	})
end

local Module1 = {}
Module1.__index = Module1
setmetatable(Module1, Module)

function Module1.new(Sample)
	-- upvalues: Module (copy), Module1 (copy)
	if typeof(Sample) ~= "table" and typeof(Sample) ~= "string" then
		error("any() expects to be passed a typename string or a prototype class. Please pass one or use anything() to match any object.")
	end
	local NewModule = Module.new(Sample)
	setmetatable(NewModule, Module1)
	
	return NewModule
end

function Module1:asymmetricMatch(p1)
	-- upvalues: GetTypeFunction (copy), InstanceofFunction (copy)
	local Type = GetTypeFunction(self.sample)
	local Type1 = GetTypeFunction(p1)
	
	return if Type == "table" and Type1 == "table" or Type == "error" and Type1 == "error" then InstanceofFunction(p1, self.sample) else Type == "string" and self.sample == Type1
end

function Module1:toString(): string
	return "Any"
end

function Module1:getExpectedType(): string
	return (tostring(self.sample))
end

function Module1:toAsymmetricMatcher(): string
	return "Any<" .. tostring(self.sample) .. ">"
end

local Module2 = {}
Module2.__index = Module2
setmetatable(Module2, Module)

function Module2.new(Sample)
	-- upvalues: Module (copy), Module2 (copy)
	local NewModule = Module.new(Sample)
	setmetatable(NewModule, Module2)
	
	return NewModule
end

function Module2:asymmetricMatch(p1): boolean
	-- upvalues: IsUndefinedFunction (copy)
	return not IsUndefinedFunction(p1)
end

function Module2:toString(): string
	return "Anything"
end

function Module2:toAsymmetricMatcher(): string
	return "Anything"
end

local Module3 = {}
Module3.__index = Module3
setmetatable(Module3, Module)

function Module3.new(Sample)
	-- upvalues: Module (copy), Module3 (copy)
	local NewModule = Module.new(Sample)
	setmetatable(NewModule, Module3)
	
	return NewModule
end

function Module3:asymmetricMatch(p1)
	-- upvalues: IsUndefinedFunction (copy)
	return IsUndefinedFunction(p1)
end

function Module3:toString(): string
	return "Nothing"
end

function Module3:getExpectedType(): string
	return "nil"
end

function Module3:toAsymmetricMatcher(): string
	return "Nothing"
end

local Module4 = {}
Module4.__index = Module4
setmetatable(Module4, Module)

function Module4.new(Sample, p1: boolean)
	-- upvalues: Module (copy), Module4 (copy)
	if p1 == nil then
		p1 = false
	end
	local NewModule = Module.new(Sample, p1)
	setmetatable(NewModule, Module4)
	
	return NewModule
end

function Module4:asymmetricMatch(p1): boolean
	-- upvalues: Array (copy), EqualsFunction (copy)
	if not Array.isArray(self.sample) then
		error(string.format("You must provide an array to %s, not '%s'.", self:toString(), (typeof(self.sample))))
	end
	local v1: boolean = #self.sample == 0 or (if Array.isArray(p1) and Array.every(self.sample, function(p2)
		-- upvalues: Array (upval), p1 (copy), EqualsFunction (upval)
		return Array.some(p1, function(p3)
			-- upvalues: EqualsFunction (upval), p2 (copy)
			return EqualsFunction(p2, p3)
		end)
	end) then true else false)
	
	return if self.inverse then not v1 else v1
end

function Module4.toString(p1): string
	return if p1.inverse then "ArrayNotContaining" else "ArrayContaining"
end

function Module4:getExpectedType(): string
	return "array"
end

local Module5 = {}
Module5.__index = Module5
setmetatable(Module5, Module)

function Module5.new(Sample, p1: boolean)
	-- upvalues: Module (copy), Module5 (copy)
	if p1 == nil then
		p1 = false
	end
	local NewModule = Module.new(Sample, p1)
	setmetatable(NewModule, Module5)
	
	return NewModule
end

function Module5:asymmetricMatch(p1): boolean
	-- upvalues: HasPropertyFunction (copy), EqualsFunction (copy)
	if typeof(self.sample) ~= "table" then
		error(string.format("You must provide an object to %s, not '%s'.", self:toString(), (typeof(self.sample))))
	end
	local Flag = true
	
	for i, value in pairs(self.sample) do
		if not HasPropertyFunction(p1, i) or not EqualsFunction(value, p1[i]) then
			Flag = false
			break
		end
	end
	return if self.inverse then not Flag else Flag
end

function Module5.toString(p2): string
	return if p2.inverse then "ObjectNotContaining" else "ObjectContaining"
end

function Module5:getExpectedType(): string
	return "object"
end

local Module6 = {}
Module6.__index = Module6
setmetatable(Module6, Module)

function Module6.new(Sample, p2: boolean)
	-- upvalues: IsAFunction (copy), Module (copy), Module6 (copy)
	if p2 == nil then
		p2 = false
	end
	if not IsAFunction("string", Sample) then
		error("Expected is not a String")
	end
	local NewModule = Module.new(Sample, p2)
	setmetatable(NewModule, Module6)
	
	return NewModule
end

function Module6:asymmetricMatch(p2: string): boolean
	-- upvalues: IsAFunction (copy)
	local StartIndex = IsAFunction("string", p2) and p2:find(self.sample, 1, true)
	
	return if self.inverse then not StartIndex else not not StartIndex
end

function Module6.toString(p2): string
	return if p2.inverse then "StringNotContaining" else "StringContaining"
end

function Module6:getExpectedType(): string
	return "string"
end

local Module7 = {}
Module7.__index = Module7
setmetatable(Module7, Module)

function Module7.new(Sample, p2: boolean)
	-- upvalues: IsAFunction (copy), Module (copy), Module7 (copy)
	if p2 == nil then
		p2 = false
	end
	if not IsAFunction("string", Sample) and not IsAFunction("regexp", Sample) then
		error("Expected is not a String")
	end
	local NewModule = Module.new(Sample, p2)
	setmetatable(NewModule, Module7)
	
	return NewModule
end

function Module7:asymmetricMatch(p2: string): boolean
	-- upvalues: IsAFunction (copy)
	local StartIndex = false
	
	if IsAFunction("string", p2) then
		if IsAFunction("string", self.sample) then
			self.sample = string.gsub(self.sample, "\27%[", "\27%%[")
			StartIndex = p2:find(self.sample)
		else
			StartIndex = self.sample:test(p2)
		end
	end
	return if self.inverse then not StartIndex else not not StartIndex
end

function Module7.toString(p2): string
	return if p2.inverse then "StringNotMatching" else "StringMatching"
end

function Module7:getExpectedType(): string
	return "string"
end

local self = setmetatable({}, { __index = Module })
self.__index = self

function self.new(Sample, p2, p3)
	-- upvalues: Boolean (copy), IsAFunction (copy), Error1 (copy), Module (copy), self (copy)
	local Precision = if p2 == nil then 2 else p2
	local P48 = p3 ~= nil and p3
	
	if not Boolean.toJSBoolean(IsAFunction("number", Sample)) then
		error(Error1.new("Expected is not a Number"))
	end
	if not Boolean.toJSBoolean(IsAFunction("number", Precision)) then
		error(Error1.new("Precision is not a Number"))
	end
	local NewModule = Module.new(Sample)
	setmetatable(NewModule, self)
	NewModule.inverse = P48
	NewModule.precision = Precision
	
	return NewModule
end

function self:asymmetricMatch(p2): boolean
	-- upvalues: Boolean (copy), IsAFunction (copy)
	if Boolean.toJSBoolean(IsAFunction("number", p2)) then
		local IsSampleMatch: boolean = p2 == 1e999 and self.sample == 1e999 or (p2 == -1e999 and self.sample == -1e999 or math.abs(self.sample - p2) < math.pow(10, -self.precision) / 2)
		
		return if Boolean.toJSBoolean(self.inverse) then not Boolean.toJSBoolean(IsSampleMatch) else IsSampleMatch
	else
		return false
	end
end

function self.toString(p2): string
	-- upvalues: Boolean (copy)
	return ("Number%sCloseTo"):format(if Boolean.toJSBoolean(p2.inverse) then "Not" else "")
end

function self:getExpectedType(): string
	return "number"
end

function self:toAsymmetricMatcher()
	-- upvalues: Array (copy), PluralizeFunction (copy)
	return Array.join({
		self:toString(),
		self.sample,
		("(%s)"):format((tostring(PluralizeFunction("digit", self.precision))))
	}, " ")
end

local Module8 = {}
Module8.__index = Module8
setmetatable(Module8, Module)

function Module8.new(p2)
	-- upvalues: Module (copy), Module8 (copy)
	local NewModule = Module.new(nil, p2)
	setmetatable(NewModule, Module8)
	
	return NewModule
end

function Module8.asymmetricMatch(p2, p3): boolean
	local IsFunction = nil
	if typeof(p3) == "function" then
		IsFunction = true
	elseif typeof(p3) == "table" or typeof(p3) == "userdata" then
		local Meta = getmetatable(p3)
		IsFunction = typeof(Meta) == "table" and typeof(Meta.__call) == "function"
	else
		IsFunction = false
	end
	return if p2.inverse then not IsFunction else IsFunction
end

function Module8.toString(p2): string
	return (if p2.inverse then "Not " else "") .. "Callable"
end

function Module8:getExpectedType(): string
	return "function"
end

function Module8:toAsymmetricMatcher()
	return self:toString()
end

return {
	AsymmetricMatcher = Module,
	any = function(p2)
		-- upvalues: Module1 (copy)
		return Module1.new(p2)
	end,
	anything = function()
		-- upvalues: Module2 (copy)
		return Module2.new()
	end,
	nothing = function()
		-- upvalues: Module3 (copy)
		return Module3.new()
	end,
	arrayContaining = function(p2)
		-- upvalues: Module4 (copy)
		return Module4.new(p2)
	end,
	arrayNotContaining = function(p2)
		-- upvalues: Module4 (copy)
		return Module4.new(p2, true)
	end,
	objectContaining = function(p2)
		-- upvalues: Module5 (copy)
		return Module5.new(p2)
	end,
	objectNotContaining = function(p2)
		-- upvalues: Module5 (copy)
		return Module5.new(p2, true)
	end,
	stringContaining = function(p2)
		-- upvalues: Module6 (copy)
		return Module6.new(p2)
	end,
	stringNotContaining = function(p2)
		-- upvalues: Module6 (copy)
		return Module6.new(p2, true)
	end,
	stringMatching = function(p2)
		-- upvalues: Module7 (copy)
		return Module7.new(p2)
	end,
	stringNotMatching = function(p2)
		-- upvalues: Module7 (copy)
		return Module7.new(p2, true)
	end,
	closeTo = function(p2, p3)
		-- upvalues: self (copy)
		return self.new(p2, p3)
	end,
	notCloseTo = function(p2, p3)
		-- upvalues: self (copy)
		return self.new(p2, p3, true)
	end,
	callable = function()
		-- upvalues: Module8 (copy)
		return Module8.new()
	end,
	notCallable = function()
		-- upvalues: Module8 (copy)
		return Module8.new(true)
	end
}