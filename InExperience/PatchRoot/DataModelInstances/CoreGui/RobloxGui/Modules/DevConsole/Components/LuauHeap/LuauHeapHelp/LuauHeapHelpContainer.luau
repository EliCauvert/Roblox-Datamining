local ReactModule = require(game:GetService("CorePackages").Packages.React)
local LuauHeapHelpViewModule = require(script.Parent.LuauHeapHelpView)
local UseLuauHeapHelpViewModelModule = require(script.Parent.useLuauHeapHelpViewModel)

return function(p1)
	-- upvalues: UseLuauHeapHelpViewModelModule (copy), ReactModule (copy), LuauHeapHelpViewModule (copy)
	return ReactModule.createElement(LuauHeapHelpViewModule, (UseLuauHeapHelpViewModelModule(p1)))
end