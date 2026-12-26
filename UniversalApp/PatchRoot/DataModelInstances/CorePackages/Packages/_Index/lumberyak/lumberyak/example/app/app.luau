-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local AppLoggerModule = require(script.Parent.appLogger)
local PageModule = require(script.Parent.Parent.page.page)
AppLoggerModule:addSink(require(script.Parent.PrintSink).new(AppLoggerModule.Levels.Error))

return function()
	-- upvalues: AppLoggerModule (copy), PageModule (copy)
	AppLoggerModule:info("calling {root}")
	PageModule.init(AppLoggerModule)
	
	return PageModule.doSomething()
end