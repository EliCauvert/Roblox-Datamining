local Parent = script.Parent.Parent
local LuauPolyfillModule = require(Parent.LuauPolyfill)
local Array = LuauPolyfillModule.Array
local Object = LuauPolyfillModule.Object
local Console = LuauPolyfillModule.console
local DocumentModule = require(script.Parent.jsHelpers.document)
local TypeErrorModule = require(script.Parent.jsHelpers.typeError)
local _ = require(Parent.PrettyFormat)
local GetQueriesForElementFunction = require(script.Parent["get-queries-for-element"]).getQueriesForElement
local GetDocumentFunction = require(script.Parent.helpers).getDocument
local LogDOMFunction = require(script.Parent["pretty-dom"]).logDOM
local QueriesModule = require(script.Parent.queries)
local config = {
	debug = function(p1, p2, p3)
		-- upvalues: Array (copy), LogDOMFunction (copy)
		return if Array.isArray(p1) then Array.forEach(p1, function(p4)
			-- upvalues: LogDOMFunction (upval), p2 (copy), p3 (copy)
			return LogDOMFunction(p4, p2, p3)
		end) else LogDOMFunction(p1, p2, p3)
	end,
	logTestingPlaygroundURL = function(Object)
		-- upvalues: GetDocumentFunction (copy), Array (copy), Console (copy)
		if Object == nil then
			Object = GetDocumentFunction()
		end
		if not Object or Array.isArray(Object) or typeof(Object) ~= "Instance" then
			Console.log("The element you're providing isn't a valid Instance.")
			
			return
		end
		if #Object:GetChildren() == 0 then
			Console.log("The provided element doesn't have any children.")
			
			return
		end
	end
}

return {
	screen = if typeof(DocumentModule) == "nil" then Array.reduce(Object.keys(QueriesModule), function(p1, Key)
		-- upvalues: TypeErrorModule (copy)
		p1[Key] = function()
			-- upvalues: TypeErrorModule (upval)
			error(TypeErrorModule.new("For queries bound to document.body a global document has to be available... Learn more: https://testing-library.com/s/screen-global-error"))
		end
		
		return p1
	end, config) else GetQueriesForElementFunction(DocumentModule, QueriesModule, config)
}