-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local Parent = script.Parent
local Parent1 = Parent.Parent
local ReactGlobalsModule = require(Parent1.ReactGlobals)
local Console = require(Parent1.LuauPolyfill).console
local ConsoleWithStackDevModule = require(Parent.consoleWithStackDev)

return if ReactGlobalsModule.__DEV__ then setmetatable({
	warn = ConsoleWithStackDevModule.warn,
	error = ConsoleWithStackDevModule.error
}, { __index = Console }) else Console