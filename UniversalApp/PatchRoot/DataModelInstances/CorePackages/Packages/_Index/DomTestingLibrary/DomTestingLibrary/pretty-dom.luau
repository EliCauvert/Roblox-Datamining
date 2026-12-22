local Parent = script.Parent.Parent
local LuauPolyfillModule = require(Parent.LuauPolyfill)
local Array = LuauPolyfillModule.Array
local Boolean = LuauPolyfillModule.Boolean
local Object = LuauPolyfillModule.Object
local Console = LuauPolyfillModule.console
local TypeErrorModule = require(script.Parent.jsHelpers.typeError)
local PrettyFormatModule = require(Parent.PrettyFormat)
local DefaultFunction = require(script.Parent.DOMElementFilter).default
local GetUserCodeFrameModule = require(script.Parent["get-user-code-frame"])
local GetDocumentFunction = require(script.Parent.helpers).getDocument
local ConfigDefaultIgnoreModule = require(script.Parent["config-default-ignore"])

local function _(): boolean
	return true
end

local function filterCommentsAndDefaultIgnoreTagsTags(p1): boolean
	-- upvalues: ConfigDefaultIgnoreModule (copy), Array (copy)
	return not Array.includes(ConfigDefaultIgnoreModule.getIgnore(), p1.ClassName)
end

local function prettyDOM(p1, EndIndex, p2): string
	-- upvalues: GetDocumentFunction (copy), Boolean (copy), TypeErrorModule (copy), filterCommentsAndDefaultIgnoreTagsTags (copy), Object (copy), PrettyFormatModule (copy), DefaultFunction (copy)
	local T = if p2 == nil then {} else p2
	
	if not p1 then
		p1 = GetDocumentFunction()
	end
	if typeof(EndIndex) ~= "number" then
		local DEBUGPRINTLIMIT = _G.DEBUG_PRINT_LIMIT
		EndIndex = Boolean.toJSBoolean(DEBUGPRINTLIMIT) and DEBUGPRINTLIMIT or 7000
	end
	if EndIndex == 0 then
		return ""
	end
	local ValueType = typeof(p1)
	
	if ValueType ~= "Instance" then
		error(TypeErrorModule.new(("Expected an Instance but got %s"):format(ValueType)))
	end
	local FormatResult: string = PrettyFormatModule.format(p1, Object.assign({}, {
		printFunctionName = false,
		plugins = {
			DefaultFunction(if T.filterNode == nil then filterCommentsAndDefaultIgnoreTagsTags else T.filterNode)
		},
		highlight = true
	}, (Object.assign({}, T, { filterNode = Object.None }))))
	
	return if EndIndex == nil or EndIndex >= #FormatResult then FormatResult else ("%s..."):format((string.sub(FormatResult, 1, EndIndex)))
end

return {
	prettyDOM = prettyDOM,
	logDOM = function(...)
		-- upvalues: GetUserCodeFrameModule (copy), Boolean (copy), Console (copy), prettyDOM (copy)
		local UserCodeFrame = GetUserCodeFrameModule.getUserCodeFrame()
		
		if Boolean.toJSBoolean(UserCodeFrame) then
			Console.log(("%s\n\n%s"):format(prettyDOM(...), UserCodeFrame))
			
			return
		else
			Console.log((prettyDOM(...)))
		end
	end,
	prettyFormat = PrettyFormatModule
}