local Parent = script.Parent
local Parent1 = Parent.Parent
local LuauPolyfillModule = require(Parent1.LuauPolyfill)
local SymbolModule = require(Parent1.Symbol)
local Object = LuauPolyfillModule.Object
local Error1 = LuauPolyfillModule.Error
local GetTypeFunction = require(Parent1.JestGetType).getType
local AsymmetricMatcher = require(Parent.asymmetricMatchers).AsymmetricMatcher
local _ = require(Parent.types)
local JestMatchersObjectExtractedModule = require(Parent.jestMatchersObject_extracted)
local JESTMATCHERSOBJECT = JestMatchersObjectExtractedModule.JEST_MATCHERS_OBJECT
local JestInternalMatcher = SymbolModule.for_("$$jest-internal-matcher")

if not _G[JESTMATCHERSOBJECT] then
	_G[JESTMATCHERSOBJECT] = {
		matchers = {},
		state = {
			assertionCalls = 0,
			expectedAssertionsNumber = nil,
			isExpectingAssertions = false,
			suppressedErrors = {}
		}
	}
end
return {
	INTERNAL_MATCHER_FLAG = JestInternalMatcher,
	getState = JestMatchersObjectExtractedModule.getState,
	setState = function(p1)
		-- upvalues: Object (copy), JESTMATCHERSOBJECT (copy)
		Object.assign(_G[JESTMATCHERSOBJECT].state, p1)
	end,
	getMatchers = function()
		-- upvalues: JESTMATCHERSOBJECT (copy)
		return _G[JESTMATCHERSOBJECT].matchers
	end,
	setMatchers = function(List, p1, p2)
		-- upvalues: Error1 (copy), GetTypeFunction (copy), AsymmetricMatcher (copy), Object (copy), JESTMATCHERSOBJECT (copy)
		for i, value in pairs(List) do
			if not p1 then
				if typeof(value) ~= "function" then
					error(Error1.new(("expect.extend: `%s` is not a valid matcher. Must be a function, is \"%s\""):format(tostring(i), (tostring(GetTypeFunction(value))))))
				end
				local Module = {}
				Module.__index = Module
				setmetatable(Module, AsymmetricMatcher)
				
				function Module.new(Message: boolean, ...)
					-- upvalues: AsymmetricMatcher (upval), Module (copy)
					if Message == nil then
						Message = false
					end
					local NewAsymmetricMatcher = AsymmetricMatcher.new({ ... }, Message)
					setmetatable(NewAsymmetricMatcher, Module)
					
					return NewAsymmetricMatcher
				end
				
				function Module:asymmetricMatch(p3)
					-- upvalues: value (copy)
					local Pass = value(self:getMatcherContext(), p3, unpack(self.sample)).pass
					
					return if self.inverse then not Pass else Pass
				end
				
				function Module.toString(p3): string
					-- upvalues: i (copy)
					return if p3.inverse then string.format("never.%s", i) else tostring(i)
				end
				
				function Module:getExpectedType(): string
					return "any"
				end
				
				function Module:toAsymmetricMatcher(): string
					local Sample = self.sample
					local Count = 1
					local Text = ""
					while Count < #Sample do
						Text ..= tostring(Sample[Count]) .. ", "
						Count += 1
					end
					return string.format("%s<%s>", self:toString(), Text .. tostring(Sample[Count]))
				end
				
				p2[i] = function(...)
					-- upvalues: Module (copy)
					return Module.new(false, ...)
				end
				
				if not p2.never then
					p2.never = {}
				end
				p2.never[i] = function(...)
					-- upvalues: Module (copy)
					return Module.new(true, ...)
				end
			end
		end
		Object.assign(_G[JESTMATCHERSOBJECT].matchers, List)
	end
}