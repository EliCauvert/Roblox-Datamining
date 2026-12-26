-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.7ms ]]

local function onlyInTestError(p1)
	return function()
		-- upvalues: p1 (copy)
		error(p1 .. " is only available in tests, not in production")
	end
end

local UnstableInfo = require(script.Scheduler)(nil)
local TracingModule = require(script.Tracing)
local TracingSubscriptionsModule = require(script.TracingSubscriptions)

if require(script.Parent.ReactGlobals).__ROACT_17_MOCK_SCHEDULER__ then
	return require(script.unstable_mock)
end
local Str = "unstable_flushAllWithoutAsserting"

local function Unstable_flushAllWithoutAsserting()
	-- upvalues: Str (copy)
	error(Str .. " is only available in tests, not in production")
end

local Str1 = "unstable_flushAll"

local function Unstable_flushAll()
	-- upvalues: Str1 (copy)
	error(Str1 .. " is only available in tests, not in production")
end

local Str2 = "unstable_flushNumberOfYields"

local function Unstable_flushNumberOfYields()
	-- upvalues: Str2 (copy)
	error(Str2 .. " is only available in tests, not in production")
end

local Str3 = "unstable_clearYields"

local function Unstable_clearYields()
	-- upvalues: Str3 (copy)
	error(Str3 .. " is only available in tests, not in production")
end

local Str4 = "unstable_clearYields"

local function Unstable_flushUntilNextPaint()
	-- upvalues: Str4 (copy)
	error(Str4 .. " is only available in tests, not in production")
end

local Str5 = "unstable_advanceTime"

local function Unstable_advanceTime()
	-- upvalues: Str5 (copy)
	error(Str5 .. " is only available in tests, not in production")
end

local Str6 = "unstable_flushExpired"

local function Unstable_flushExpired()
	-- upvalues: Str6 (copy)
	error(Str6 .. " is only available in tests, not in production")
end

local Str7 = "unstable_yieldValue"
local Str8 = "unstable_wrap"
local Module = {
	unstable_ImmediatePriority = UnstableInfo.unstable_ImmediatePriority,
	unstable_UserBlockingPriority = UnstableInfo.unstable_UserBlockingPriority,
	unstable_NormalPriority = UnstableInfo.unstable_NormalPriority,
	unstable_IdlePriority = UnstableInfo.unstable_IdlePriority,
	unstable_LowPriority = UnstableInfo.unstable_LowPriority,
	unstable_runWithPriority = UnstableInfo.unstable_runWithPriority,
	unstable_next = UnstableInfo.unstable_next,
	unstable_scheduleCallback = UnstableInfo.unstable_scheduleCallback,
	unstable_cancelCallback = UnstableInfo.unstable_cancelCallback,
	unstable_wrapCallback = UnstableInfo.unstable_wrapCallback,
	unstable_getCurrentPriorityLevel = UnstableInfo.unstable_getCurrentPriorityLevel,
	unstable_shouldYield = UnstableInfo.unstable_shouldYield,
	unstable_requestPaint = UnstableInfo.unstable_requestPaint,
	unstable_continueExecution = UnstableInfo.unstable_continueExecution,
	unstable_pauseExecution = UnstableInfo.unstable_pauseExecution,
	unstable_getFirstCallbackNode = UnstableInfo.unstable_getFirstCallbackNode,
	unstable_now = UnstableInfo.unstable_now,
	unstable_forceFrameRate = UnstableInfo.unstable_forceFrameRate,
	unstable_setSchedulerFlags = UnstableInfo.unstable_setSchedulerFlags,
	unstable_getSchedulerFlags = UnstableInfo.unstable_getSchedulerFlags,
	unstable_flushAllWithoutAsserting = Unstable_flushAllWithoutAsserting,
	unstable_flushAll = Unstable_flushAll,
	unstable_flushNumberOfYields = Unstable_flushNumberOfYields,
	unstable_clearYields = Unstable_clearYields,
	unstable_flushUntilNextPaint = Unstable_flushUntilNextPaint,
	unstable_advanceTime = Unstable_advanceTime,
	unstable_flushExpired = Unstable_flushExpired,
	unstable_yieldValue = function()
		-- upvalues: Str7 (copy)
		error(Str7 .. " is only available in tests, not in production")
	end,
	tracing = {
		unstable_wrap = function()
			-- upvalues: Str8 (copy)
			error(Str8 .. " is only available in tests, not in production")
		end,
		__interactionsRef = {},
		__subscriberRef = {}
	}
}

for i, Value in TracingModule do
	Module.tracing[i] = Value
end
for i1, Value1 in TracingSubscriptionsModule do
	Module.tracing[i1] = Value1
end
return Module