-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local LumberyakModule = require(script.Parent.Parent.Lumberyak)
local Logger = LumberyakModule.Logger
local UibloxSink = {
	maxLevel = Logger.Levels.Info,
	log = function(_, p1, p2)
		-- upvalues: Logger (copy)
		if p2.level == Logger.Levels.Error or p2.level == Logger.Levels.Warning then
			warn(p1)
		else
			print(p1)
		end
	end
}

local function v3(Str) --[[ Line: 27 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: LumberyakModule (copy), UibloxSink (copy)
	local NewResult = LumberyakModule.Logger.new(nil, Str)
	NewResult:setContext({ prefix = "[{loggerName} - {level}] - " })
	NewResult:addSink(UibloxSink)
	
	return NewResult
end

local UIBlox = v3("UIBlox")
local Module = {
	uibloxSink = UibloxSink,
	setLogLevel = function(p1, MaxLevel)
		p1.uibloxSink.maxLevel = MaxLevel
		p1:addSink(p1.uibloxSink)
	end,
	enableTraceLog = function(p1)
		-- upvalues: Logger (copy)
		p1:setLogLevel(Logger.Levels.Trace)
	end
}
setmetatable(Module, { __index = UIBlox })

return Module