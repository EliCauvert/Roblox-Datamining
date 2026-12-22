local v1 = script
local Parent = v1.Parent
local LuauPolyfillModule = require(Parent.LuauPolyfill)
local Boolean = LuauPolyfillModule.Boolean
local Error1 = LuauPolyfillModule.Error
local Object = LuauPolyfillModule.Object
local PromiseModule = require(Parent.Promise)
local JestMatcherUtilsModule = require(Parent.JestMatcherUtils)
local AsymmetricMatchersModule = require(v1.asymmetricMatchers)
local Any = AsymmetricMatchersModule.any
local Anything = AsymmetricMatchersModule.anything
local ArrayContaining = AsymmetricMatchersModule.arrayContaining
local ArrayNotContaining = AsymmetricMatchersModule.arrayNotContaining
local Callable = AsymmetricMatchersModule.callable
local NotCallable = AsymmetricMatchersModule.notCallable
local CloseTo = AsymmetricMatchersModule.closeTo
local NotCloseTo = AsymmetricMatchersModule.notCloseTo
local Nothing = AsymmetricMatchersModule.nothing
local ObjectContaining = AsymmetricMatchersModule.objectContaining
local ObjectNotContaining = AsymmetricMatchersModule.objectNotContaining
local StringContaining = AsymmetricMatchersModule.stringContaining
local StringMatching = AsymmetricMatchersModule.stringMatching
local StringNotContaining = AsymmetricMatchersModule.stringNotContaining
local StringNotMatching = AsymmetricMatchersModule.stringNotMatching
local Default = require(v1.extractExpectedAssertionsErrors).default
local Equals = require(v1.jasmineUtils).equals
local JestMatchersObjectModule = require(v1.jestMatchersObject)
local GetMatchersFunction = JestMatchersObjectModule.getMatchers
local GetStateFunction = JestMatchersObjectModule.getState
local SetMatchersFunction: (any, any, any) -> () = JestMatchersObjectModule.setMatchers
local SetStateFunction = JestMatchersObjectModule.setState
local MatchersModule = require(v1.matchers)
local SpyMatchersModule = require(v1.spyMatchers)
local ToThrowMatchersModule = require(v1.toThrowMatchers)
local Matchers = ToThrowMatchersModule.matchers
local CreateMatcherFunction = ToThrowMatchersModule.createMatcher
local _ = require(v1.types)
local UtilsModule = require(v1.utils)
local IterableEquality = UtilsModule.iterableEquality
local SubsetEquality = UtilsModule.subsetEquality
local Callback1 = nil
local Callback3 = nil
local self = setmetatable({}, { __index = Error1 })
self.__index = self

function self.new(MatcherErrorMessageResult)
	-- upvalues: Error1 (copy), self (copy)
	return (setmetatable(Error1.new(MatcherErrorMessageResult), self))
end

local function _(p1): boolean
	-- upvalues: Boolean (copy)
	return not not Boolean.toJSBoolean(p1) and (if typeof(p1) == "table" then typeof(p1.andThen) == "function" else typeof(p1) == "function" and typeof(p1.andThen) == "function")
end

local _ = function(p1)
	return function(p2, p3, p4)
		-- upvalues: p1 (copy)
		return p1(p2, table.unpack({ p3, p4, true }))
	end
end

local _ = function(p1, p2)
	-- upvalues: CreateMatcherFunction (copy)
	return if p1 == "toThrow" or p1 == "toThrowError" then CreateMatcherFunction(p1, true) elseif p1 == "toThrowErrorMatchingSnapshot" or p1 == "toThrowErrorMatchingInlineSnapshot" then function(p3, p4, p5)
		-- upvalues: p2 (copy)
		return p2(p3, table.unpack({ p4, p5, true }))
	end else nil
end

local Callback2 = nil
local Callback = nil

local function expect_(_, Promise, ...)
	-- upvalues: GetMatchersFunction (copy), self (copy), CreateMatcherFunction (copy), Boolean (copy), Callback1 (ref), Callback2 (ref), Callback (ref)
	if #{ ... } ~= 0 then
		error("Expect takes at most one argument.")
	end
	local config = {
		never = {},
		rejects = { never = {} },
		resolves = { never = {} }
	}
	local NewResult = self.new()
	
	for i, value in pairs((GetMatchersFunction())) do
		local Matcher = if i == "toThrow" or i == "toThrowError" then CreateMatcherFunction(i, true) elseif i == "toThrowErrorMatchingSnapshot" or i == "toThrowErrorMatchingInlineSnapshot" then function(p1, p2, p3)
			-- upvalues: value (copy)
			return value(p1, table.unpack({ p2, p3, true }))
		end else nil
		local Matcher1 = Boolean.toJSBoolean(Matcher) and Matcher or value
		config[i] = Callback1(value, false, "", Promise)
		config.never[i] = Callback1(value, true, "", Promise)
		config.resolves[i] = Callback2(i, Matcher1, false, Promise, NewResult)
		config.resolves.never[i] = Callback2(i, Matcher1, true, Promise, NewResult)
		config.rejects[i] = Callback(i, Matcher1, false, Promise, NewResult)
		config.rejects.never[i] = Callback(i, Matcher1, true, Promise, NewResult)
	end
	return config
end

local _ = function(Callback)
	-- upvalues: JestMatcherUtilsModule (copy)
	return if Callback then Callback() else JestMatcherUtilsModule.RECEIVED_COLOR("No message was specified for this matcher.")
end

Callback2 = function(p1, p2, IsNot, Promise, NewResult)
	-- upvalues: Boolean (copy), self (copy), JestMatcherUtilsModule (copy), Callback1 (ref), PromiseModule (copy)
	return function(...)
		-- upvalues: IsNot (copy), Promise (copy), Boolean (upval), self (upval), JestMatcherUtilsModule (upval), p1 (copy), Callback1 (upval), p2 (copy), NewResult (copy), PromiseModule (upval)
		local list = { ... }
		local config = { promise = "resolves", isNot = IsNot }
		
		if not Boolean.toJSBoolean(Promise) or not (if typeof(Promise) == "table" then typeof(Promise.andThen) == "function" else typeof(Promise) == "function" and typeof(Promise.andThen) == "function") then
			error(self.new(JestMatcherUtilsModule.matcherErrorMessage(JestMatcherUtilsModule.matcherHint(p1, nil, "", config), ("%s value must be a promise"):format((tostring(JestMatcherUtilsModule.RECEIVED_COLOR("received")))), JestMatcherUtilsModule.printWithType("Received", Promise, JestMatcherUtilsModule.printReceived))))
		end
		local NewResult1 = self.new()
		
		return Promise:andThen(function(Result)
			-- upvalues: Callback1 (upval), p2 (upval), IsNot (upval), NewResult1 (copy), list (copy)
			return Callback1(p2, IsNot, "resolves", Result, NewResult1)(table.unpack(list))
		end, function(p3)
			-- upvalues: NewResult (upval), JestMatcherUtilsModule (upval), p1 (upval), config (copy), PromiseModule (upval)
			NewResult.message = tostring(JestMatcherUtilsModule.matcherHint(p1, nil, "", config)) .. "\n\n" .. "Received promise rejected instead of resolved\n" .. ("Rejected to value: %s"):format(JestMatcherUtilsModule.printReceived(p3))
			
			return PromiseModule.reject(NewResult)
		end)
	end
end

Callback = function(p1, p2, IsNot, Callback, NewResult)
	-- upvalues: Boolean (copy), self (copy), JestMatcherUtilsModule (copy), PromiseModule (copy), Callback1 (ref)
	return function(...)
		-- upvalues: IsNot (copy), Callback (copy), Boolean (upval), self (upval), JestMatcherUtilsModule (upval), p1 (copy), NewResult (copy), PromiseModule (upval), Callback1 (upval), p2 (copy)
		local list = { ... }
		local config = { promise = "rejects", isNot = IsNot }
		local CallbackResult = if typeof(Callback) == "function" then Callback() else Callback
		
		if not Boolean.toJSBoolean(CallbackResult) or not (if typeof(CallbackResult) == "table" then typeof(CallbackResult.andThen) == "function" else typeof(CallbackResult) == "function" and typeof(CallbackResult.andThen) == "function") then
			error(self.new(JestMatcherUtilsModule.matcherErrorMessage(JestMatcherUtilsModule.matcherHint(p1, nil, "", config), ("%s value must be a promise or a function returning a promise"):format((tostring(JestMatcherUtilsModule.RECEIVED_COLOR("received")))), JestMatcherUtilsModule.printWithType("Received", Callback, JestMatcherUtilsModule.printReceived))))
		end
		local NewResult1 = self.new()
		
		return CallbackResult:andThen(function(Result)
			-- upvalues: NewResult (upval), JestMatcherUtilsModule (upval), p1 (upval), config (copy), PromiseModule (upval)
			NewResult.message = tostring(JestMatcherUtilsModule.matcherHint(p1, nil, "", config)) .. "\n\n" .. "Received promise resolved instead of rejected\n" .. ("Resolved to value: %s"):format(JestMatcherUtilsModule.printReceived(Result))
			
			return PromiseModule.reject(NewResult)
		end, function(p3)
			-- upvalues: Callback1 (upval), p2 (upval), IsNot (upval), NewResult1 (copy), list (copy)
			return Callback1(p2, IsNot, "rejects", p3, NewResult1)(table.unpack(list))
		end)
	end
end

Callback1 = function(Callback, IsNot, Promise, p1, NewResult)
	-- upvalues: Object (copy), IterableEquality (copy), SubsetEquality (copy), JestMatcherUtilsModule (copy), Equals (copy), GetStateFunction (copy), Callback3 (ref), self (copy), Error1 (copy)
	local function throwingMatcher(...)
		-- upvalues: Object (upval), IterableEquality (upval), SubsetEquality (upval), JestMatcherUtilsModule (upval), Equals (upval), NewResult (copy), IsNot (copy), Promise (copy), GetStateFunction (upval), Callback3 (upval), self (upval), Error1 (upval), throwingMatcher (copy), Callback (copy), p1 (copy)
		local Flag = true
		local config = {
			dontThrow = function()
				-- upvalues: Flag (ref)
				Flag = false
			end,
			equals = Equals,
			error = NewResult,
			isNot = IsNot,
			promise = Promise,
			utils = Object.assign({
				iterableEquality = IterableEquality,
				subsetEquality = SubsetEquality
			}, JestMatcherUtilsModule)
		}
		Object.assign(config, GetStateFunction())
		
		local function processResult(p2, p3)
			-- upvalues: Callback3 (upval), GetStateFunction (upval), IsNot (upval), JestMatcherUtilsModule (upval), NewResult (upval), self (upval), Object (upval), Flag (ref)
			Callback3(p2)
			GetStateFunction().assertionCalls = GetStateFunction().assertionCalls + 1
			
			if p2.pass and IsNot or not p2.pass and not IsNot then
				local MessageFunction = p2.message
				local MessageResult = if MessageFunction then MessageFunction() else JestMatcherUtilsModule.RECEIVED_COLOR("No message was specified for this matcher.")
				local NewResult1 = nil
				
				if NewResult then
					NewResult1 = NewResult
					NewResult1.message = MessageResult
				elseif p3 then
					error("Currently async is not implemented")
				else
					NewResult1 = self.new(MessageResult)
				end
				NewResult1.matcherResult = Object.assign({}, p2, { message = MessageResult })
				
				if Flag then
					error(NewResult1)
					
					return
				end
				table.insert(GetStateFunction().suppressedErrors, NewResult1)
			end
		end
		
		local function _(p2)
			-- upvalues: Error1 (upval), throwingMatcher (upval)
			if Error1.captureStackTrace and typeof(p2) == "table" then
				Error1.captureStackTrace(p2, throwingMatcher)
			end
			error(p2)
		end
		
		local Success, Result = pcall(function(...)
			-- upvalues: Callback (upval), config (copy), p1 (upval), processResult (copy)
			processResult((Callback(config, p1, ...)))
		end, ...)
		
		if not Success then
			if Error1.captureStackTrace and typeof(Result) == "table" then
				Error1.captureStackTrace(Result, throwingMatcher)
			end
			error(Result)
		end
	end
	
	return throwingMatcher
end

Callback3 = function(p1)
	-- upvalues: JestMatcherUtilsModule (copy)
	if typeof(p1) ~= "table" or typeof(p1.pass) ~= "boolean" or p1.message and typeof(p1.message) ~= "string" and typeof(p1.message) ~= "function" then
		error("Unexpected return from a matcher function.\n" .. "Matcher functions should " .. "return an object in the following format:\n" .. "  {message?: string | function, pass: boolean}\n" .. JestMatcherUtilsModule.stringify(p1) .. " was returned")
	end
end

local ExpectModule = {}

function ExpectModule.extend(p1)
	-- upvalues: SetMatchersFunction (copy), ExpectModule (copy)
	SetMatchersFunction(p1, false, ExpectModule)
end

ExpectModule.anything = Anything
ExpectModule.any = Any
ExpectModule.nothing = Nothing
ExpectModule.never = {
	arrayContaining = ArrayNotContaining,
	closeTo = NotCloseTo,
	objectContaining = ObjectNotContaining,
	stringContaining = StringNotContaining,
	stringMatching = StringNotMatching,
	callable = NotCallable
}
ExpectModule.objectContaining = ObjectContaining
ExpectModule.arrayContaining = ArrayContaining
ExpectModule.closeTo = CloseTo
ExpectModule.stringContaining = StringContaining
ExpectModule.stringMatching = StringMatching
ExpectModule.callable = Callable

local function assertions(ExpectedAssertionsNumber)
	-- upvalues: Error1 (copy), assertions (copy), SetStateFunction (copy)
	local NewError = Error1.new()
	
	if Error1.captureStackTrace then
		Error1.captureStackTrace(NewError, assertions)
	end
	SetStateFunction({
		expectedAssertionsNumber = ExpectedAssertionsNumber,
		expectedAssertionsNumberError = NewError
	})
end

local function hasAssertions(...)
	-- upvalues: Error1 (copy), hasAssertions (copy), JestMatcherUtilsModule (copy), SetStateFunction (copy)
	local list = { ... }
	local NewError = Error1.new()
	
	if Error1.captureStackTrace then
		Error1.captureStackTrace(NewError, hasAssertions)
	end
	JestMatcherUtilsModule.ensureNoExpected(list[1], ".hasAssertions")
	SetStateFunction({
		isExpectingAssertions = true,
		isExpectingAssertionsError = NewError
	})
end

SetMatchersFunction(MatchersModule, true, ExpectModule)
SetMatchersFunction(SpyMatchersModule, true, ExpectModule)
SetMatchersFunction(Matchers, true, ExpectModule)
ExpectModule.addSnapshotSerializer = require(Parent.JestSnapshot).plugins.addSerializer
ExpectModule.assertions = assertions
ExpectModule.hasAssertions = hasAssertions
ExpectModule.getState = GetStateFunction
ExpectModule.setState = SetStateFunction
ExpectModule.extractExpectedAssertionsErrors = Default
local JestSnapshotModule = require(Parent.JestSnapshot)
SetMatchersFunction({
	toMatchSnapshot = JestSnapshotModule.toMatchSnapshot,
	toThrowErrorMatchingSnapshot = JestSnapshotModule.toThrowErrorMatchingSnapshot
}, false, ExpectModule)
setmetatable(ExpectModule, { __call = expect_ })

return ExpectModule