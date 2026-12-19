local LuauPolyfillModule = require(script.Parent.Parent.LuauPolyfill)
local Array = LuauPolyfillModule.Array
local Boolean = LuauPolyfillModule.Boolean
local Error1 = LuauPolyfillModule.Error
local Object = LuauPolyfillModule.Object
local ConfigDefaultIgnoreModule = require(script.Parent["config-default-ignore"])
local _ = require(script.Parent.types.config)
local PrettyDOMFunction = require(script.Parent["pretty-dom"]).prettyDOM
local AssignResult = {
	testIdAttribute = "data-testid",
	asyncUtilTimeout = 1000,
	defaultHidden = false,
	showOriginalStackTrace = false,
	throwSuggestions = false,
	_disableExpensiveErrorDiagnostics = false,
	computedStyleSupportsPseudoElements = false,
	asyncWrapper = function(Callback)
		return Callback()
	end,
	unstable_advanceTimersWrapper = function(Callback)
		return Callback()
	end,
	eventWrapper = function(Callback)
		return Callback()
	end,
	defaultIgnore = ConfigDefaultIgnoreModule.getIgnore(),
	getElementError = function(p1, p2)
		-- upvalues: PrettyDOMFunction (copy), Error1 (copy), Array (copy), Boolean (copy)
		local NewError = Error1.new(Array.join(Array.filter({ p1, (PrettyDOMFunction(p2)) }, Boolean.toJSBoolean), "\n\n"))
		NewError.name = "TestingLibraryElementError"
		
		return NewError
	end
}

return {
	runWithExpensiveErrorDiagnosticsDisabled = function(Callback)
		-- upvalues: AssignResult (ref)
		local Success, Result = pcall(function()
			-- upvalues: AssignResult (upval), Callback (copy)
			AssignResult._disableExpensiveErrorDiagnostics = true
			
			return Callback()
		end)
		AssignResult._disableExpensiveErrorDiagnostics = false
		
		if not Success then
			error(Result)
		end
		return Result
	end,
	configure = function(Callback)
		-- upvalues: AssignResult (ref), ConfigDefaultIgnoreModule (copy), Object (copy)
		if typeof(Callback) == "function" then
			Callback = Callback(AssignResult)
		end
		if Callback.defaultIgnore then
			ConfigDefaultIgnoreModule.setIgnore(Callback.defaultIgnore)
		end
		AssignResult = Object.assign({}, Object.assign(AssignResult, { defaultIgnore = Object.None }), Callback)
	end,
	getConfig = function()
		-- upvalues: ConfigDefaultIgnoreModule (copy), Object (copy), AssignResult (ref)
		return Object.assign({}, AssignResult, { defaultIgnore = ConfigDefaultIgnoreModule.getIgnore() })
	end
}