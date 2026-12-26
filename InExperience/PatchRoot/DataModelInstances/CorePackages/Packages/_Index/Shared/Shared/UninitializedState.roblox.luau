-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local ConsoleModule = require(script.Parent.console)
local ReactGlobalsModule = require(script.Parent.Parent.ReactGlobals)
local Module = {}
setmetatable(Module, {
	__metatable = "UninitializedState",
	__index = function(_, _)
		-- upvalues: ReactGlobalsModule (copy), ConsoleModule (copy)
		if ReactGlobalsModule.__DEV__ then
			ConsoleModule.warn("Attempted to access uninitialized state. Use setState to initialize state")
		end
		return nil
	end,
	__newindex = function(_, _)
		-- upvalues: ReactGlobalsModule (copy), ConsoleModule (copy)
		if ReactGlobalsModule.__DEV__ then
			ConsoleModule.error("Attempted to directly mutate state. Use setState to assign new values to state.")
		end
		return nil
	end,
	__tostring = function(_): string
		return "<uninitialized component state>"
	end
})

return Module