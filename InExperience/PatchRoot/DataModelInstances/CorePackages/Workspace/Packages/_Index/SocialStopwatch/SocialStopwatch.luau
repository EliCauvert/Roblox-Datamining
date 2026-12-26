-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.3ms ]]

local _ = require(script.Types)
local Stopwatch = require(script.initializeStopwatch)()

return {
	["jest.config"] = script["jest.config"],
	Events = require(script.Events),
	Stopwatch = Stopwatch,
	TestUtils = { resetStopwatchState = Stopwatch._unsafeClearEventLog }
}