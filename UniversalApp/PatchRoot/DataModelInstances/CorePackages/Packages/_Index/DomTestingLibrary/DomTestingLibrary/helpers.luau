local Parent = script.Parent.Parent
local LuauPolyfillModule = require(Parent.LuauPolyfill)
local Array = LuauPolyfillModule.Array
local Boolean = LuauPolyfillModule.Boolean
local Error1 = LuauPolyfillModule.Error
local TypeErrorModule = require(script.Parent.jsHelpers.typeError)
local DocumentModule = require(script.Parent.jsHelpers.document)

return {
	getWindowFromNode = function(p1)
		-- upvalues: Boolean (copy), Error1 (copy), Array (copy)
		if Boolean.toJSBoolean(p1.defaultView) then
			return p1.defaultView
		elseif Boolean.toJSBoolean(p1.ownerDocument) and Boolean.toJSBoolean(p1.ownerDocument.defaultView) then
			return p1.ownerDocument.defaultView
		elseif Boolean.toJSBoolean(p1.window) then
			return p1.window
		elseif Boolean.toJSBoolean(p1.ownerDocument) and Boolean.toJSBoolean(p1.ownerDocument.defaultView == nil) then
			error(Error1.new("It looks like the window object is not available for the provided node."))
			
			return
		else
			if typeof(p1.andThen) == "function" then
				error(Error1.new("It looks like you passed a Promise object instead of a DOM node. Did you do something like `fireEvent.click(screen.findBy...` when you meant to use a `getBy` query `fireEvent.click(screen.getBy...`, or await the findBy query `fireEvent.click(await screen.findBy...`?"))
				
				return
			end
			if Array.isArray(p1) then
				error(Error1.new("It looks like you passed an Array instead of a DOM node. Did you do something like `fireEvent.click(screen.getAllBy...` when you meant to use a `getBy` query `fireEvent.click(screen.getBy...`?"))
				
				return
			end
			if typeof(p1.debug) == "function" and typeof(p1.logTestingPlaygroundURL) == "function" then
				error(Error1.new("It looks like you passed a `screen` object. Did you do something like `fireEvent.click(screen, ...` when you meant to use a query, e.g. `fireEvent.click(screen.getBy..., `?"))
				
				return
			else
				error(Error1.new(("The given node is not an Element, the node type is: %s."):format((typeof(p1)))))
			end
		end
	end,
	getDocument = function()
		-- upvalues: DocumentModule (copy)
		return DocumentModule
	end,
	checkContainerType = function(p1)
		-- upvalues: TypeErrorModule (copy)
		local function _(p2): string
			return (typeof(p2))
		end
		
		if not p1 or typeof(p1.GetChildren) ~= "function" then
			error(TypeErrorModule.new(("Expected container to be an Element, a Document or a DocumentFragment but got %s."):format((typeof(p1)))))
		end
	end,
	jestFakeTimersAreEnabled = function()
		-- upvalues: Parent (copy)
		local Jest = require(Parent.JestGlobals).jest
		
		return Jest ~= nil and pcall(Jest.getTimerCount)
	end,
	TEXT_NODE = 3
}