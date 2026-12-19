local UniversalAppRootFlagsModule = require(script.Parent.UniversalAppRootFlags)

return {
	HomeDebugSubtab = function()
		-- upvalues: UniversalAppRootFlagsModule (copy)
		return UniversalAppRootFlagsModule.FFlagDebugHomeSubtab
	end
}