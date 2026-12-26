-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local ReactModule = require(game:GetService("CorePackages").Packages.React)
local LuauHeapHelpViewModule = require(script.Parent.LuauHeapHelpView)
local UseLuauHeapHelpViewModelModule = require(script.Parent.useLuauHeapHelpViewModel)

return function(p1)
	-- upvalues: UseLuauHeapHelpViewModelModule (copy), ReactModule (copy), LuauHeapHelpViewModule (copy)
	return ReactModule.createElement(LuauHeapHelpViewModule, (UseLuauHeapHelpViewModelModule(p1)))
end