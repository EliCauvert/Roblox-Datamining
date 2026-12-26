-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local TracingModule = require(script.Parent.Tracing)
local TracingSubscriptionsModule = require(script.Parent.TracingSubscriptions)
local SchedulerHostConfigMockModule = require(script.Parent.forks["SchedulerHostConfig.mock"])
local v1 = require(script.Parent.Scheduler)(SchedulerHostConfigMockModule)
local Module = { tracing = {} }

for i, Value in v1 do
	Module[i] = Value
end
for i1, Value1 in TracingModule do
	Module.tracing[i1] = Value1
end
for i2, Value2 in TracingSubscriptionsModule do
	Module.tracing[i2] = Value2
end
Module.unstable_flushAllWithoutAsserting = SchedulerHostConfigMockModule.unstable_flushAllWithoutAsserting
Module.unstable_flushNumberOfYields = SchedulerHostConfigMockModule.unstable_flushNumberOfYields
Module.unstable_flushExpired = SchedulerHostConfigMockModule.unstable_flushExpired
Module.unstable_clearYields = SchedulerHostConfigMockModule.unstable_clearYields
Module.unstable_flushUntilNextPaint = SchedulerHostConfigMockModule.unstable_flushUntilNextPaint
Module.unstable_flushAll = SchedulerHostConfigMockModule.unstable_flushAll
Module.unstable_yieldValue = SchedulerHostConfigMockModule.unstable_yieldValue
Module.unstable_advanceTime = SchedulerHostConfigMockModule.unstable_advanceTime
Module.unstable_Profiling = v1.unstable_Profiling

return Module