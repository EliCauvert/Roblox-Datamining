-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local Module = {
	Levels = {
		Error = "MockError",
		Warning = "MockWarning",
		Info = "MockInfo",
		Debug = "MockDebug",
		Trace = "MockTrace",
		fromString = function(): string
			return "MockInfo"
		end
	}
}
Module.__index = Module

function Module.new()
	-- upvalues: Module (copy)
	return (setmetatable({}, Module))
end

function Module.setParent() end

function Module.setContext() end

function Module.addSink() end

function Module.error() end

function Module.warning() end

function Module.info() end

function Module.debug() end

function Module.trace() end

return Module