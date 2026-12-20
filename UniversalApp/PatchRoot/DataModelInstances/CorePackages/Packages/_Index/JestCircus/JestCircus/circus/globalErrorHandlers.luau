local CombinedModule = require(script.Parent.combined)

return {
	injectGlobalErrorHandlers = CombinedModule.injectGlobalErrorHandlers,
	restoreGlobalErrorHandlers = CombinedModule.restoreGlobalErrorHandlers
}