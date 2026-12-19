local Parent = script.Parent.Parent.Parent
local LuauPolyfillModule = require(Parent.LuauPolyfill)
local Array = LuauPolyfillModule.Array
local Boolean = LuauPolyfillModule.Boolean
local Error1 = LuauPolyfillModule.Error
local PromiseModule = require(Parent.Promise)
local Callback1 = nil
local Callback = nil
local _getError = nil
local GetErrorStack = nil
local Callback2 = nil
local RegExpModule = require(Parent.RegExp)

local function separateMessageFromStack(Message)
	-- upvalues: RegExpModule (copy)
	if not Message then
		return { message = "", stack = "" }
	end
	local Message1 = Message
	local Stack = ""
	local ExecResult = RegExpModule("^(\\s*LoadedCode.*:\\d+)?(: )?(.*)$"):exec(Message)
	
	if ExecResult then
		Message1 = ExecResult[4]
		Stack = ExecResult[2]
	end
	return { message = Message1, stack = Stack }
end

local DedentFunction = require(Parent.RobloxShared).dedent
local _ = require(Parent.JestTestResult)
local _ = require(Parent.JestTypes)
local JestUtilModule = require(Parent.JestUtil)
local ErrorWithStack = JestUtilModule.ErrorWithStack
local ConvertDescriptorToStringFunction = JestUtilModule.convertDescriptorToString
local FormatTimeFunction = JestUtilModule.formatTime
local FormatFunction = require(Parent.PrettyFormat).format
local StateModule = require(script.Parent.state_)
local ROOTDESCRIBEBLOCKNAME = StateModule.ROOT_DESCRIBE_BLOCK_NAME
local GetStateFunction = StateModule.getState

local function _(p1): boolean
	return debug.info(p1, "a") > 1
end

local _ = function(_): boolean
	return false
end

local function hasEnabledTest(p1)
	-- upvalues: GetStateFunction (copy), Array (copy), hasEnabledTest (copy), Callback (ref)
	local State = GetStateFunction()
	local HasFocusedTests = State.hasFocusedTests
	local TestNamePattern = State.testNamePattern
	
	return Array.some(p1.children, function(p2)
		-- upvalues: hasEnabledTest (upval), HasFocusedTests (copy), TestNamePattern (copy), Callback (upval)
		return if p2.type == "describeBlock" then hasEnabledTest(p2) else not (p2.mode == "skip" or (HasFocusedTests and p2.mode ~= "only" or TestNamePattern and not TestNamePattern:test(Callback(p2))))
	end)
end

local function getAllHooksForDescribe(Describe)
	-- upvalues: GetStateFunction (copy), Array (copy), hasEnabledTest (copy), Callback (ref)
	local config = { afterAll = {}, beforeAll = {} }
	local State = GetStateFunction()
	local HasFocusedTests = State.hasFocusedTests
	local TestNamePattern = State.testNamePattern
	
	if Array.some(Describe.children, function(p1)
		-- upvalues: hasEnabledTest (upval), HasFocusedTests (copy), TestNamePattern (copy), Callback (upval)
		return if p1.type == "describeBlock" then hasEnabledTest(p1) else not (p1.mode == "skip" or (HasFocusedTests and p1.mode ~= "only" or TestNamePattern and not TestNamePattern:test(Callback(p1))))
	end) then
		for _, hook in ipairs(Describe.hooks) do
			if hook.type == "beforeAll" then
				table.insert(config.beforeAll, hook)
			elseif hook.type == "afterAll" then
				table.insert(config.afterAll, hook)
			end
		end
	end
	return config
end

local function describeBlockHasTests(p1)
	-- upvalues: Array (copy), describeBlockHasTests (copy)
	return Array.some(p1.children, function(p2)
		-- upvalues: describeBlockHasTests (upval)
		return p2.type == "test" or describeBlockHasTests(p2)
	end)
end

local function _makeTimeoutMessage(Timeout, IsHook): string
	-- upvalues: FormatTimeFunction (copy)
	return ("Exceeded timeout of %s for a %s.\nUse jest.setTimeout(newTimeout) to increase the timeout value, if this is a long-running test."):format(FormatTimeFunction(Timeout), if IsHook then "hook" else "test")
end

local SetTimeoutFunction = LuauPolyfillModule.setTimeout
local ClearTimeoutFunction = LuauPolyfillModule.clearTimeout

local _ = function(p1)
	-- upvalues: Boolean (copy)
	return Boolean.toJSBoolean(p1) and (Boolean.toJSBoolean(p1.message) and Boolean.toJSBoolean(p1.stack))
end

local function makeRunResult(p1, p2)
	-- upvalues: Callback1 (ref), Array (copy), _getError (ref), GetErrorStack (ref)
	return {
		testResults = Callback1(p1),
		unhandledErrors = Array.map(Array.map(p2, _getError), GetErrorStack)
	}
end

local function makeSingleTestResult(Test)
	-- upvalues: GetStateFunction (copy), Callback2 (ref), Array (copy), _getError (ref), GetErrorStack (ref)
	local _ = GetStateFunction().includeTestLocationInResult
	local List = {}
	local Parent = Test
	local Status = Test.status
	Callback2(Status, "Status should be present after tests are run.")
	repeat
		table.insert(List, 1, Parent.name)
		Parent = Parent.parent
	until Parent == nil
	local MapResult = Array.map(Test.errors, _getError)
	
	return {
		location = nil,
		duration = Test.duration,
		errors = Array.map(MapResult, GetErrorStack),
		errorsDetailed = MapResult,
		invocations = Test.invocations,
		retryReasons = Array.map(Array.map(Test.retryReasons, _getError), GetErrorStack),
		status = Status,
		testPath = Array.from(List)
	}
end

Callback1 = function(p1)
	-- upvalues: Array (copy), Callback1 (ref), makeSingleTestResult (copy)
	local ConcatResult = {}
	
	for _, child in ipairs(p1.children) do
		if child.type == "describeBlock" then
			ConcatResult = Array.concat(ConcatResult, Callback1(child))
		elseif child.type == "test" then
			table.insert(ConcatResult, (makeSingleTestResult(child)))
		end
	end
	return ConcatResult
end

Callback = function(Parent)
	-- upvalues: Array (copy)
	local List = {}
	local Parent1 = Parent
	repeat
		table.insert(List, 1, Parent1.name)
		Parent1 = Parent1.parent
	until Parent1 == nil
	table.remove(List, 1)
	
	return Array.join(List, " ")
end

_getError = function(Entry)
	-- upvalues: Array (copy), Error1 (copy), Boolean (copy), FormatFunction (copy)
	local Entry1 = nil
	local Entry2 = nil
	if Array.isArray(Entry) then
		Entry1 = Entry[1]
		Entry2 = Entry[2]
	else
		Entry1 = Entry
		Entry2 = Error1.new()
	end
	if Entry1 == nil or typeof(Entry1.stack) ~= "string" and not Boolean.toJSBoolean(Entry1.message) then
		Entry2.message = ("thrown: %s"):format(FormatFunction(Entry1, { maxDepth = 3 }))
		
		return Entry2
	else
		return Entry1
	end
end

GetErrorStack = function(p2)
	return if typeof(p2.stack) == "string" then if string.find(p2.stack, p2.message, nil, true) then p2.stack else p2.message .. "\n" .. p2.stack else p2.message
end

local function addErrorToEachTestUnderDescribe(p2, p3, p4)
	-- upvalues: addErrorToEachTestUnderDescribe (copy)
	for _, child in ipairs(p2.children) do
		if child.type == "describeBlock" then
			addErrorToEachTestUnderDescribe(child, p3, p4)
		elseif child.type == "test" then
			table.insert(child.errors, { p3, p4 })
		end
	end
end

Callback2 = function(Status, p5)
	-- upvalues: Boolean (copy), Error1 (copy)
	if not Boolean.toJSBoolean(Status) then
		error(Error1.new(p5))
	end
end

return {
	makeDescribe = function(p5, Parent, p6)
		-- upvalues: Boolean (copy), ConvertDescriptorToStringFunction (copy)
		return {
			type = "describeBlock",
			children = {},
			hooks = {},
			mode = if Parent == nil or Boolean.toJSBoolean(p6) then p6 else Parent.mode,
			name = ConvertDescriptorToStringFunction(p5),
			parent = Parent,
			tests = {}
		}
	end,
	makeTest = function(Fn, Mode, p5, Parent, Timeout, AsyncError, Failing)
		-- upvalues: ConvertDescriptorToStringFunction (copy)
		return {
			type = "test",
			duration = nil,
			invocations = 0,
			seenDone = false,
			startedAt = nil,
			status = nil,
			asyncError = AsyncError,
			errors = {},
			failing = Failing,
			fn = Fn,
			mode = Mode,
			name = ConvertDescriptorToStringFunction(p5),
			parent = Parent,
			retryReasons = {},
			timeout = Timeout
		}
	end,
	getAllHooksForDescribe = getAllHooksForDescribe,
	getEachHooksForTest = function(p5)
		-- upvalues: Array (copy), Boolean (copy)
		local config = { afterEach = {}, beforeEach = {} }
		local Parent = p5.parent
		repeat
			local List = {}
			for _, hook in ipairs(Parent.hooks) do
				if hook.type == "beforeEach" then
					table.insert(List, hook)
				elseif hook.type == "afterEach" then
					table.insert(config.afterEach, hook)
				end
			end
			config.beforeEach = Array.concat({}, List, config.beforeEach)
			Parent = Parent.parent
		until not Boolean.toJSBoolean(Parent)
		return config
	end,
	describeBlockHasTests = describeBlockHasTests,
	callAsyncCircusFn = function(Test, p5, p6)
		-- upvalues: PromiseModule (copy), SetTimeoutFunction (copy), _makeTimeoutMessage (copy), ErrorWithStack (copy), Boolean (copy), FormatFunction (copy), DedentFunction (copy), ClearTimeoutFunction (copy), separateMessageFromStack (copy), Error1 (copy)
		local IsHook = p6.isHook
		local Timeout = p6.timeout
		local v1 = nil
		local Flag = false
		local FnFunction = Test.fn
		local AsyncError = Test.asyncError
		
		return PromiseModule.new(function(Callback1: () -> (), Callback: (any) -> ())
			-- upvalues: v1 (ref), SetTimeoutFunction (upval), _makeTimeoutMessage (upval), Timeout (copy), IsHook (copy), FnFunction (copy), ErrorWithStack (upval), Flag (ref), Test (copy), Boolean (upval), FormatFunction (upval), PromiseModule (upval), AsyncError (copy), DedentFunction (upval), p5 (copy)
			v1 = SetTimeoutFunction(function()
				-- upvalues: Callback (copy), _makeTimeoutMessage (upval), Timeout (upval), IsHook (upval)
				return Callback(_makeTimeoutMessage(Timeout, IsHook))
			end, Timeout)
			
			if debug.info(FnFunction, "a") > 1 then
				local Promise = nil
				
				local function done(p7)
					-- upvalues: ErrorWithStack (upval), done (copy), Flag (upval), Test (upval), Boolean (upval), FormatFunction (upval), Callback (copy), PromiseModule (upval), Promise (ref), AsyncError (upval), DedentFunction (upval), Callback1 (copy)
					local NewErrorWithStack = ErrorWithStack.new(nil, done)
					
					if Flag or not Test.seenDone then
						Test.seenDone = true
					else
						NewErrorWithStack.message = "Expected done to be called once, but it was called multiple times."
						
						if Boolean.toJSBoolean(p7) then
							NewErrorWithStack.message ..= " Reason: " .. FormatFunction(p7, { maxDepth = 3 })
						end
						Callback(NewErrorWithStack)
						error(NewErrorWithStack)
					end
					PromiseModule.delay(0):andThen(function()
						-- upvalues: Promise (upval), AsyncError (upval), DedentFunction (upval), FormatFunction (upval), Callback (upval), p7 (copy), Boolean (upval), NewErrorWithStack (copy), Flag (upval), Callback1 (upval)
						if Promise ~= nil then
							AsyncError.message = DedentFunction(("\n      Test functions cannot both take a 'done' callback and return something. Either use a 'done' callback, or return a promise.\n      Returned value: %s\n      "):format(FormatFunction(Promise, { maxDepth = 3 })))
							
							return Callback(AsyncError)
						end
						local v2 = nil
						if Boolean.toJSBoolean(p7) and (Boolean.toJSBoolean(p7.message) and Boolean.toJSBoolean(p7.stack)) then
							v2 = p7
						else
							v2 = NewErrorWithStack
							NewErrorWithStack.message = ("Failed: %s"):format(FormatFunction(p7, { maxDepth = 3 }))
						end
						if Flag and Boolean.toJSBoolean(p7) then
							v2.message = "Caught error after test environment was torn down\n\n" .. v2.message
							error(v2)
						end
						return if Boolean.toJSBoolean(p7) then Callback(v2) else Callback1()
					end)
				end
				
				Promise = FnFunction(p5, done)
				
				return
			end
			local Promise = nil
			local Success, Result = pcall(FnFunction, p5)
			
			if not Success then
				Callback(Result)
				
				return
			end
			Promise = Result
			
			if typeof(Promise) == "table" and Promise ~= nil and typeof(Promise.andThen) == "function" then
				Promise:andThen(function()
					-- upvalues: Callback1 (copy)
					return Callback1()
				end, Callback)
				
				return
			end
			if IsHook or Promise == nil then
				Callback1()
				
				return
			else
				Callback((DedentFunction(("\ntest functions can only return Promise or undefined.\n      Returned value: %s\n      "):format(FormatFunction(Promise, { maxDepth = 3 })))))
			end
		end):andThen(function()
			-- upvalues: Flag (ref), ClearTimeoutFunction (upval), v1 (ref)
			Flag = true
			ClearTimeoutFunction(v1)
		end):catch(function(Err)
			-- upvalues: Flag (ref), ClearTimeoutFunction (upval), v1 (ref), separateMessageFromStack (upval), Error1 (upval)
			Flag = true
			ClearTimeoutFunction(v1)
			
			if typeof(Err) == "string" then
				local SeparateMessageFromStackResult = separateMessageFromStack(Err)
				local NewError = Error1.new(SeparateMessageFromStackResult.message)
				NewError.__stack = SeparateMessageFromStackResult.stack
				Error1.__recalculateStacktrace(NewError)
				error(NewError)
			end
			error(Err)
		end)
	end,
	getTestDuration = function(p5)
		local StartedAt = p5.startedAt
		
		return if typeof(StartedAt) == "number" then DateTime.now().UnixTimestampMillis - StartedAt else nil
	end,
	makeRunResult = makeRunResult,
	makeSingleTestResult = makeSingleTestResult,
	getTestID = Callback,
	addErrorToEachTestUnderDescribe = addErrorToEachTestUnderDescribe,
	invariant = Callback2,
	parseSingleTestResult = function(Test)
		-- upvalues: Array (copy), ROOTDESCRIBEBLOCKNAME (copy), Boolean (copy)
		local FilterResult = Array.filter(Test.testPath, function(ROOTDESCRIBEBLOCKNAME1): boolean
			-- upvalues: ROOTDESCRIBEBLOCKNAME (upval)
			return ROOTDESCRIBEBLOCKNAME1 ~= ROOTDESCRIBEBLOCKNAME
		end)
		local Removed = table.remove(FilterResult)
		
		return {
			numPassingAsserts = 0,
			ancestorTitles = FilterResult,
			duration = Test.duration,
			failureDetails = Test.errorsDetailed,
			failureMessages = Array.from(Test.errors),
			fullName = if Boolean.toJSBoolean(Removed) then Array.join(Array.concat(FilterResult, Removed), " ") else Array.join(FilterResult, " "),
			invocations = Test.invocations,
			location = Test.location,
			retryReasons = Array.from(Test.retryReasons),
			status = if Test.status == "skip" then "pending" elseif Test.status == "todo" then "todo" elseif #Test.errors > 0 then "failed" else "passed",
			title = Test.testPath[#Test.testPath]
		}
	end
}