local Parent = script.Parent.Parent.Parent
local Boolean = require(Parent.LuauPolyfill).Boolean
local PromiseModule = require(Parent.Promise)
local _ = require(Parent.JestTypes)
local StateModule = require(script.Parent.state)
local DispatchFunction = StateModule.dispatch
local GetStateFunction = StateModule.getState
local TypesModule = require(script.Parent.types)
local RETRYTIMES = TypesModule.RETRY_TIMES
local WAITBEFORERETRY = TypesModule.WAIT_BEFORE_RETRY
local RETRYIMMEDIATELY = TypesModule.RETRY_IMMEDIATELY
local UtilsModule = require(script.Parent.utils)
local CallAsyncCircusFnFunction = UtilsModule.callAsyncCircusFn
local GetAllHooksForDescribeFunction = UtilsModule.getAllHooksForDescribe
local GetEachHooksForTestFunction = UtilsModule.getEachHooksForTest
local GetTestIDFunction = UtilsModule.getTestID
local InvariantFunction = UtilsModule.invariant
local MakeRunResultFunction = UtilsModule.makeRunResult
local Callback = nil
local Callback2 = nil
local Callback1 = nil
local Callback3 = nil

local function run()
	-- upvalues: PromiseModule (copy), GetStateFunction (copy), DispatchFunction (copy), Callback (ref), MakeRunResultFunction (copy)
	return PromiseModule.resolve():andThen(function()
		-- upvalues: GetStateFunction (upval), DispatchFunction (upval), Callback (upval), MakeRunResultFunction (upval)
		local RootDescribeBlock = GetStateFunction().rootDescribeBlock
		DispatchFunction({ name = "run_start" }):expect()
		Callback(RootDescribeBlock):expect()
		DispatchFunction({ name = "run_finish" }):expect()
		
		return MakeRunResultFunction(GetStateFunction().rootDescribeBlock, GetStateFunction().unhandledErrors)
	end)
end

Callback = function(DescribeBlock)
	-- upvalues: PromiseModule (copy), DispatchFunction (copy), GetAllHooksForDescribeFunction (copy), Callback1 (ref), RETRYTIMES (copy), WAITBEFORERETRY (copy), RETRYIMMEDIATELY (copy), Callback2 (ref), Callback (ref)
	return PromiseModule.resolve():andThen(function()
		-- upvalues: DispatchFunction (upval), DescribeBlock (copy), GetAllHooksForDescribeFunction (upval), Callback1 (upval), RETRYTIMES (upval), WAITBEFORERETRY (upval), RETRYIMMEDIATELY (upval), PromiseModule (upval), Callback2 (upval), Callback (upval)
		DispatchFunction({
			name = "run_describe_start",
			describeBlock = DescribeBlock
		}):expect()
		local AllHooksForDescribe = GetAllHooksForDescribeFunction(DescribeBlock)
		local BeforeAll = AllHooksForDescribe.beforeAll
		local AfterAll = AllHooksForDescribe.afterAll
		local IsSkip = DescribeBlock.mode == "skip"
		
		if not IsSkip then
			for _, Hook in ipairs(BeforeAll) do
				Callback1({ describeBlock = DescribeBlock, hook = Hook }):expect()
			end
		end
		local Number: number? = tonumber(_G[RETRYTIMES], 10)
		local Number1: number = if Number == nil then 0 else Number
		local Number2: number = tonumber(_G[WAITBEFORERETRY], 10) or 0
		local Entry = _G[RETRYIMMEDIATELY] or false
		local List = {}
		
		local function rerunTest(Test)
			-- upvalues: Number1 (copy), DispatchFunction (upval), Number2 (copy), PromiseModule (upval), Callback2 (upval), IsSkip (copy)
			local Count: number = Number1
			while Count > 0 and #Test.errors > 0 do
				DispatchFunction({ name = "test_retry", test = Test }):expect()
				
				if Number2 > 0 then
					PromiseModule.new(function(p1)
						-- upvalues: Number2 (upval)
						task.delay(Number2 / 1000, p1)
					end):expect()
				end
				Callback2(Test, IsSkip):expect()
				Count -= 1
			end
		end
		
		local function _(Test, p1, p2)
			-- upvalues: Entry (copy), List (copy), rerunTest (copy)
			if #Test.errors == 0 or p1 or not p2 then return end
			if Entry then
				rerunTest(Test)
				
				return
			else
				table.insert(List, Test)
			end
		end
		
		for _, child in ipairs(DescribeBlock.children) do
			if child.type == "describeBlock" then
				Callback(child):expect()
			elseif child.type == "test" then
				local v1 = #child.errors > 0
				local IsNumberAbove = Number1 > 0
				Callback2(child, IsSkip):expect()
				
				if #child.errors ~= 0 and not v1 and IsNumberAbove then
					if Entry then
						rerunTest(child)
					else
						table.insert(List, child)
					end
				end
			end
		end
		for _, value in ipairs(List) do
			rerunTest(value)
		end
		if not IsSkip then
			for _, Hook1 in ipairs(AfterAll) do
				Callback1({ describeBlock = DescribeBlock, hook = Hook1 }):expect()
			end
		end
		DispatchFunction({
			name = "run_describe_finish",
			describeBlock = DescribeBlock
		}):expect()
	end)
end

Callback2 = function(Test, IsSkip)
	-- upvalues: PromiseModule (copy), DispatchFunction (copy), GetStateFunction (copy), GetTestIDFunction (copy), GetEachHooksForTestFunction (copy), Callback1 (ref), Callback3 (ref)
	return PromiseModule.resolve():andThen(function()
		-- upvalues: DispatchFunction (upval), Test (copy), GetStateFunction (upval), IsSkip (copy), GetTestIDFunction (upval), GetEachHooksForTestFunction (upval), Callback1 (upval), Callback3 (upval)
		DispatchFunction({ name = "test_start", test = Test }):expect()
		local TestContext = {}
		local State = GetStateFunction()
		local HasFocusedTests = State.hasFocusedTests
		local TestNamePattern = State.testNamePattern
		
		if IsSkip or (Test.mode == "skip" or (HasFocusedTests and Test.mode ~= "only" or TestNamePattern and not TestNamePattern:test(GetTestIDFunction(Test)))) then
			DispatchFunction({ name = "test_skip", test = Test }):expect()
			
			return
		end
		if Test.mode == "todo" then
			DispatchFunction({ name = "test_todo", test = Test }):expect()
			
			return
		end
		local EachHooksForTest = GetEachHooksForTestFunction(Test)
		local AfterEach = EachHooksForTest.afterEach
		
		for _, Hook in ipairs(EachHooksForTest.beforeEach) do
			if #Test.errors > 0 then break end
			Callback1({ hook = Hook, test = Test, testContext = TestContext }):expect()
		end
		Callback3(Test, TestContext):expect()
		
		for _, Hook1 in ipairs(AfterEach) do
			Callback1({ hook = Hook1, test = Test, testContext = TestContext }):expect()
		end
		DispatchFunction({ name = "test_done", test = Test }):expect()
	end)
end

Callback1 = function(p1)
	-- upvalues: PromiseModule (copy), DispatchFunction (copy), Boolean (copy), GetStateFunction (copy), CallAsyncCircusFnFunction (copy)
	local Hook = p1.hook
	local Test = p1.test
	local DescribeBlock = p1.describeBlock
	local TestContext = p1.testContext
	
	return PromiseModule.resolve():andThen(function()
		-- upvalues: DispatchFunction (upval), Hook (copy), Boolean (upval), GetStateFunction (upval), CallAsyncCircusFnFunction (upval), TestContext (copy), DescribeBlock (copy), Test (copy)
		DispatchFunction({ name = "hook_start", hook = Hook }):expect()
		local Timeout = if Boolean.toJSBoolean(Hook.timeout) and Hook.timeout ~= nil then Hook.timeout else GetStateFunction().testTimeout
		local Success, Result = pcall(function()
			-- upvalues: CallAsyncCircusFnFunction (upval), Hook (upval), TestContext (upval), Timeout (copy), DispatchFunction (upval), DescribeBlock (upval), Test (upval)
			CallAsyncCircusFnFunction(Hook, TestContext, { isHook = true, timeout = Timeout }):expect()
			DispatchFunction({
				name = "hook_success",
				describeBlock = DescribeBlock,
				hook = Hook,
				test = Test
			}):expect()
		end)
		
		if not Success then
			DispatchFunction({
				name = "hook_failure",
				describeBlock = DescribeBlock,
				error = Result,
				hook = Hook,
				test = Test
			}):expect()
		end
	end)
end

Callback3 = function(Test, TestContext)
	-- upvalues: PromiseModule (copy), DispatchFunction (copy), Boolean (copy), GetStateFunction (copy), InvariantFunction (copy), CallAsyncCircusFnFunction (copy)
	return PromiseModule.resolve():andThen(function()
		-- upvalues: DispatchFunction (upval), Test (copy), Boolean (upval), GetStateFunction (upval), InvariantFunction (upval), CallAsyncCircusFnFunction (upval), TestContext (copy)
		DispatchFunction({ name = "test_fn_start", test = Test }):expect()
		local Timeout = Boolean.toJSBoolean(Test.timeout) and Test.timeout or GetStateFunction().testTimeout
		InvariantFunction(Test.fn, "Tests with no 'fn' should have 'mode' set to 'skipped'")
		
		if #Test.errors > 0 then return end
		local Success, Result = pcall(function()
			-- upvalues: CallAsyncCircusFnFunction (upval), Test (upval), TestContext (upval), Timeout (copy), DispatchFunction (upval)
			CallAsyncCircusFnFunction(Test, TestContext, { isHook = false, timeout = Timeout }):expect()
			
			if Test.failing then
				Test.asyncError.message = "Failing test passed even though it was supposed to fail. Remove `.failing` to remove error."
				DispatchFunction({
					name = "test_fn_failure",
					error = Test.asyncError,
					test = Test
				})
				
				return
			else
				DispatchFunction({ name = "test_fn_success", test = Test }):expect()
			end
		end)
		
		if not Success then
			if Test.failing then
				DispatchFunction({ name = "test_fn_success", test = Test })
				
				return
			end
			DispatchFunction({ name = "test_fn_failure", error = Result, test = Test }):expect()
		end
	end)
end

return { default = run }