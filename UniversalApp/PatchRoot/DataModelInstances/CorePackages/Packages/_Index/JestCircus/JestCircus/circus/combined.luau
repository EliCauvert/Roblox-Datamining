local Parent = script.Parent.Parent.Parent
local _ = require(Parent.JestTypes)
local Callback = nil
local LuauPolyfillModule = require(Parent.LuauPolyfill)
local Array = LuauPolyfillModule.Array
local Boolean = LuauPolyfillModule.Boolean
local Error = LuauPolyfillModule.Error
local RegExpModule = require(Parent.RegExp)
local TypesModule = require(script.Parent.types)
local TESTTIMEOUTSYMBOL = TypesModule.TEST_TIMEOUT_SYMBOL
local LOGERRORSBEFORERETRY = TypesModule.LOG_ERRORS_BEFORE_RETRY
local UtilsModule = require(script.Parent.utils)
local AddErrorToEachTestUnderDescribeFunction = UtilsModule.addErrorToEachTestUnderDescribe
local DescribeBlockHasTestsFunction = UtilsModule.describeBlockHasTests
local GetTestDurationFunction = UtilsModule.getTestDuration
local InvariantFunction = UtilsModule.invariant
local MakeDescribeFunction = UtilsModule.makeDescribe
local MakeTestFunction = UtilsModule.makeTest

local function eventHandler(_, p1, State)
	-- upvalues: Error (copy), MakeDescribeFunction (copy), InvariantFunction (copy), Boolean (copy), DescribeBlockHasTestsFunction (copy), Array (copy), MakeTestFunction (copy), AddErrorToEachTestUnderDescribeFunction (copy), GetTestDurationFunction (copy), LOGERRORSBEFORERETRY (copy), TESTTIMEOUTSYMBOL (copy), RegExpModule (copy)
	if p1.name == "include_test_location_in_result" then
		State.includeTestLocationInResult = true
		
		return
	end
	if p1.name == "hook_start" then
		p1.hook.seenDone = false
		
		return
	end
	if p1.name == "start_describe_definition" then
		local BlockName = p1.blockName
		local Mode = p1.mode
		local CurrentDescribeBlock = State.currentDescribeBlock
		local CurrentlyRunningTest = State.currentlyRunningTest
		
		if CurrentlyRunningTest == nil then
			local Describe = MakeDescribeFunction(BlockName, CurrentDescribeBlock, Mode)
			table.insert(CurrentDescribeBlock.children, Describe)
			State.currentDescribeBlock = Describe
			
			return
		else
			table.insert(CurrentlyRunningTest.errors, Error.new(("Cannot nest a describe inside a test. Describe block \"%s\" cannot run because it is nested within \"%s\"."):format(BlockName, CurrentlyRunningTest.name)))
			
			return
		end
	else
		if p1.name == "finish_describe_definition" then
			local CurrentDescribeBlock = State.currentDescribeBlock
			InvariantFunction(CurrentDescribeBlock, "currentDescribeBlock must be there")
			
			if not Boolean.toJSBoolean(DescribeBlockHasTestsFunction(CurrentDescribeBlock)) then
				Array.forEach(CurrentDescribeBlock.hooks, function(p2)
					-- upvalues: State (copy)
					p2.asyncError.message = ("Invalid: %s() may not be used in a describe block containing no tests."):format(p2.type)
					table.insert(State.unhandledErrors, p2.asyncError)
				end)
			end
			if not (CurrentDescribeBlock.mode == "only" and Array.some(CurrentDescribeBlock.children, function(p2): boolean
				return p2.type == "test" and p2.mode == "only"
			end)) then
				Array.forEach(CurrentDescribeBlock.children, function(p2)
					-- upvalues: Boolean (upval), CurrentDescribeBlock (copy)
					if p2.type == "test" and not Boolean.toJSBoolean(p2.mode) then
						p2.mode = CurrentDescribeBlock.mode
					end
				end)
			end
			if not Boolean.toJSBoolean(State.hasFocusedTests) and CurrentDescribeBlock.mode ~= "skip" and Array.some(CurrentDescribeBlock.children, function(p2): boolean
				return p2.type == "test" and p2.mode == "only"
			end) then
				State.hasFocusedTests = true
			end
			if CurrentDescribeBlock.parent ~= nil then
				State.currentDescribeBlock = CurrentDescribeBlock.parent
				
				return
			end
		elseif p1.name == "add_hook" then
			local CurrentDescribeBlock1 = State.currentDescribeBlock
			local CurrentlyRunningTest = State.currentlyRunningTest
			local HasStarted = State.hasStarted
			local AsyncError = p1.asyncError
			local Fn = p1.fn
			local HookType = p1.hookType
			local Timeout = p1.timeout
			
			if CurrentlyRunningTest ~= nil then
				table.insert(CurrentlyRunningTest.errors, Error.new(("Hooks cannot be defined inside tests. Hook of type \"%s\" is nested within \"%s\"."):format(HookType, CurrentlyRunningTest.name)))
				
				return
			end
			if Boolean.toJSBoolean(HasStarted) then
				table.insert(State.unhandledErrors, Error.new("Cannot add a hook after tests have started running. Hooks must be defined synchronously."))
				
				return
			else
				table.insert(CurrentDescribeBlock1.hooks, {
					seenDone = false,
					asyncError = AsyncError,
					fn = Fn,
					parent = CurrentDescribeBlock1,
					timeout = Timeout,
					type = HookType
				})
				
				return
			end
		elseif p1.name == "add_test" then
			local CurrentDescribeBlock2 = State.currentDescribeBlock
			local CurrentlyRunningTest = State.currentlyRunningTest
			local HasStarted = State.hasStarted
			local AsyncError = p1.asyncError
			local Fn = p1.fn
			local Mode = p1.mode
			local TestName = p1.testName
			local Timeout = p1.timeout
			local Failing = p1.failing
			
			if CurrentlyRunningTest ~= nil then
				table.insert(CurrentlyRunningTest.errors, Error.new(("Tests cannot be nested. Test \"%s\" cannot run because it is nested within \"%s\"."):format(TestName, CurrentlyRunningTest.name)))
				
				return
			end
			if Boolean.toJSBoolean(HasStarted) then
				table.insert(State.unhandledErrors, Error.new("Cannot add a test after tests have started running. Tests must be defined synchronously."))
				
				return
			end
			local Test = MakeTestFunction(Fn, Mode, TestName, CurrentDescribeBlock2, Timeout, AsyncError, Failing)
			
			if CurrentDescribeBlock2.mode ~= "skip" and Test.mode == "only" then
				State.hasFocusedTests = true
			end
			table.insert(CurrentDescribeBlock2.children, Test)
			table.insert(CurrentDescribeBlock2.tests, Test)
			
			return
		elseif p1.name == "hook_failure" then
			local Test = p1.test
			local DescribeBlock = p1.describeBlock
			local Error1 = p1.error
			local Hook = p1.hook
			local AsyncError = Hook.asyncError
			local Type = Hook.type
			
			if Type == "beforeAll" then
				InvariantFunction(DescribeBlock, "always present for `*All` hooks")
				AddErrorToEachTestUnderDescribeFunction(DescribeBlock, Error1, AsyncError)
				
				return
			end
			if Type == "afterAll" then
				table.insert(State.unhandledErrors, { Error1, AsyncError })
				
				return
			else
				InvariantFunction(Test, "always present for `*Each` hooks")
				table.insert(Test.errors, { Error1, AsyncError })
				
				return
			end
		else
			if p1.name == "test_skip" then
				p1.test.status = "skip"
				
				return
			end
			if p1.name == "test_todo" then
				p1.test.status = "todo"
				
				return
			end
			if p1.name == "test_done" then
				p1.test.duration = GetTestDurationFunction(p1.test)
				p1.test.status = "done"
				State.currentlyRunningTest = nil
				
				return
			end
			if p1.name == "test_start" then
				State.currentlyRunningTest = p1.test
				p1.test.startedAt = DateTime.now().UnixTimestampMillis
				local Test = p1.test
				Test.invocations += 1
				
				return
			end
			if p1.name == "test_fn_start" then
				p1.test.seenDone = false
				
				return
			end
			if p1.name == "test_fn_failure" then
				table.insert(p1.test.errors, { p1.error, p1.test.asyncError })
				
				return
			end
			if p1.name == "test_retry" then
				if _G[LOGERRORSBEFORERETRY] then
					for _, _error in ipairs(p1.test.errors) do
						table.insert(p1.test.retryReasons, _error)
					end
				end
				p1.test.errors = {}
				
				return
			elseif p1.name == "run_start" then
				State.hasStarted = true
				
				if Boolean.toJSBoolean(_G[TESTTIMEOUTSYMBOL]) then
					State.testTimeout = _G[TESTTIMEOUTSYMBOL]
					
					return
				end
			elseif p1.name == "run_finish" then return end
			if p1.name == "setup" then
				if Boolean.toJSBoolean(p1.testNamePattern) then
					State.testNamePattern = RegExpModule(p1.testNamePattern, "i")
					
					return
				end
			elseif p1.name == "teardown" then return end
			if p1.name == "error" then
				if State.currentlyRunningTest == nil then
					table.insert(State.unhandledErrors, p1.error)
					
					return
				else
					table.insert(State.currentlyRunningTest.errors, p1.error)
					
					return
				end
			end
		end
	end
end

local Array1 = require(Parent.LuauPolyfill).Array
local config = {
	listeners = function(_, ...)
		return {}
	end
}
local uncaught = nil

uncaught = function(p2)
	-- upvalues: Callback (ref)
	Callback({ name = "error", error = p2 })
end

local _ = require(Parent.LuauPolyfill)
local PromiseModule = require(Parent.Promise)
local STATESYM = require(script.Parent.types).STATE_SYM
local MakeDescribeFunction1 = require(script.Parent.utils).makeDescribe
local List = {
	eventHandler,
	require(script.Parent.formatNodeAssertErrors).default
}
local StateModule = require(script.Parent.state_)
local ROOTDESCRIBEBLOCKNAME = StateModule.ROOT_DESCRIBE_BLOCK_NAME

local function createState()
	-- upvalues: MakeDescribeFunction1 (copy), ROOTDESCRIBEBLOCKNAME (copy)
	local Describe = MakeDescribeFunction1(ROOTDESCRIBEBLOCKNAME)
	
	return {
		currentlyRunningTest = nil,
		expand = nil,
		hasFocusedTests = false,
		hasStarted = false,
		includeTestLocationInResult = false,
		parentProcess = nil,
		testNamePattern = nil,
		testTimeout = 5000,
		currentDescribeBlock = Describe,
		rootDescribeBlock = Describe,
		unhandledErrors = {}
	}
end

_G[STATESYM] = createState()
local GetStateFunction = StateModule.getState

Callback = function(p2)
	-- upvalues: List (copy), GetStateFunction (copy)
	for _, value in ipairs(List) do
		value(nil, p2, GetStateFunction())
	end
end

return {
	eventHandler = eventHandler,
	injectGlobalErrorHandlers = function(p3)
		-- upvalues: Array1 (copy), config (copy), uncaught (ref)
		local SliceResult = Array1.slice(config:listeners("uncaughtException"))
		local SliceResult1 = Array1.slice(config:listeners("unhandledRejection"))
		p3:removeAllListeners("uncaughtException")
		p3:removeAllListeners("unhandledRejection")
		p3:on("uncaughtException", uncaught)
		p3:on("unhandledRejection", uncaught)
		
		return {
			uncaughtException = SliceResult,
			unhandledRejection = SliceResult1
		}
	end,
	restoreGlobalErrorHandlers = function(p3, p4)
		-- upvalues: uncaught (ref)
		p3:removeListener("uncaughtException", uncaught)
		p3:removeListener("unhandledRejection", uncaught)
		
		for _, value in ipairs(p4.uncaughtException) do
			p3:on("uncaughtException", value)
		end
		for _, value1 in ipairs(p4.unhandledRejection) do
			p3:on("unhandledRejection", value1)
		end
	end,
	ROOT_DESCRIBE_BLOCK_NAME = ROOTDESCRIBEBLOCKNAME,
	resetState = function()
		-- upvalues: STATESYM (copy), createState (copy)
		_G[STATESYM] = createState()
	end,
	getState = GetStateFunction,
	setState = function(p5)
		-- upvalues: STATESYM (copy)
		_G[STATESYM] = p5
		
		return _G[STATESYM]
	end,
	dispatch = function(p5)
		-- upvalues: PromiseModule (copy), List (copy), GetStateFunction (copy)
		return PromiseModule.resolve():andThen(function()
			-- upvalues: List (upval), p5 (copy), GetStateFunction (upval)
			for _, value in ipairs(List) do
				local Promise = value(nil, p5, GetStateFunction())
				
				if Promise ~= nil then
					Promise:expect()
				end
			end
		end)
	end,
	dispatchSync = Callback,
	addEventHandler = function(p6)
		-- upvalues: List (copy)
		table.insert(List, p6)
	end
}