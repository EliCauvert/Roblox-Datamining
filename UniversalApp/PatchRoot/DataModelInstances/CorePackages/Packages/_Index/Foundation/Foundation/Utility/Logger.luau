-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local LumberyakModule = require(script:FindFirstAncestor("Foundation").Parent.Lumberyak)
local Logger = LumberyakModule.Logger
local FoundationSink = {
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
	-- upvalues: LumberyakModule (copy), FoundationSink (copy)
	local NewResult = LumberyakModule.Logger.new(nil, Str)
	NewResult:setContext({ prefix = "[{loggerName} - {level}] - " })
	NewResult:addSink(FoundationSink)
	
	return NewResult
end

local Foundation = v3("Foundation")
local Module = {
	foundationSink = FoundationSink,
	setLogLevel = function(p1, MaxLevel)
		p1.foundationSink.maxLevel = MaxLevel
		p1:addSink(p1.foundationSink)
	end,
	enableTraceLog = function(p1)
		-- upvalues: Logger (copy)
		p1:setLogLevel(Logger.Levels.Trace)
	end
}
setmetatable(Module, { __index = Foundation })

return Module