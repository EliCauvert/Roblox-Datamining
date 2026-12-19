local Parent = script.Parent.Parent.Parent
local LuauPolyfillModule = require(Parent.LuauPolyfill)
local Array = LuauPolyfillModule.Array
local Boolean = LuauPolyfillModule.Boolean
local Object = LuauPolyfillModule.Object
local ReactIsModule = require(Parent.ReactIs)
local _ = require(script.Parent.Parent.Types)
local MarkupModule = require(script.Parent.lib.markup)
local PrintChildrenFunction = MarkupModule.printChildren
local PrintElementFunction = MarkupModule.printElement
local PrintElementAsLeafFunction = MarkupModule.printElementAsLeaf
local PrintPropsFunction = MarkupModule.printProps

local function getChildren(Enabled, p1)
	-- upvalues: Array (copy), getChildren (copy)
	local List = p1 or {}
	
	if Array.isArray(Enabled) then
		Array.forEach(Enabled, function(p2)
			-- upvalues: getChildren (upval), List (copy)
			getChildren(p2, List)
		end)
		
		return List
	end
	if Enabled ~= nil and Enabled ~= false then
		table.insert(List, Enabled)
	end
	return List
end

local function getType(p1)
	-- upvalues: Boolean (copy), ReactIsModule (copy)
	local Type = p1.type
	
	if typeof(Type) == "string" then
		return Type
	end
	if typeof(Type) == "function" then
		local DebugInfo = debug.info(Type, "n")
		
		return if Boolean.toJSBoolean(DebugInfo) then DebugInfo else "Unknown"
	end
	if typeof(Type) == "table" then
		local Meta = getmetatable(Type)
		
		if Meta ~= nil and typeof(Meta.__call) == "function" then
			return if Boolean.toJSBoolean(Type.displayName) then Type.displayName elseif Boolean.toJSBoolean(Type.name) then Type.name else "Unknown"
		end
	end
	if ReactIsModule.isFragment(p1) then
		return "React.Fragment"
	elseif ReactIsModule.isSuspense(p1) then
		return "React.Suspense"
	elseif typeof(Type) == "table" and Type ~= nil then
		if ReactIsModule.isContextProvider(p1) then
			return "Context.Provider"
		elseif ReactIsModule.isContextConsumer(p1) then
			return "Context.Consumer"
		elseif ReactIsModule.isForwardRef(p1) then
			if Boolean.toJSBoolean(Type.displayName) then
				return Type.displayName
			else
				local DebugInfo = if typeof(Type.render) == "function" and Boolean.toJSBoolean(debug.info(Type.render, "n")) then debug.info(Type.render, "n") elseif typeof(Type.render) == "table" then if Boolean.toJSBoolean(Type.render.displayName) then Type.render.displayName elseif Boolean.toJSBoolean(Type.render.name) then Type.render.name else "" else ""
				
				return if DebugInfo == "" then "ForwardRef" else "ForwardRef(" .. DebugInfo .. ")"
			end
		elseif ReactIsModule.isMemo(p1) then
			local DisplayName = if Boolean.toJSBoolean(Type.displayName) then Type.displayName elseif typeof(Type.type) == "table" and Boolean.toJSBoolean(Type.type.displayName) then Type.type.displayName elseif typeof(Type.type) == "function" and Boolean.toJSBoolean(debug.info(Type.type, "n")) then debug.info(Type.type, "n") else ""
			
			return if DisplayName == "" then "Memo" else "Memo(" .. DisplayName .. ")"
		end
	end
	return "UNDEFINED"
end

local function _(p1)
	-- upvalues: Array (copy), Object (copy)
	local Props = p1.props
	
	return Array.sort(Array.filter(Object.keys(Props), function(p2): boolean
		-- upvalues: Props (copy)
		return p2 ~= "children" and Props[p2] ~= nil
	end))
end

local function serialize(p1, p2, Text, p3: number, p4, p5)
	-- upvalues: PrintElementAsLeafFunction (copy), getType (copy), PrintElementFunction (copy), PrintPropsFunction (copy), Array (copy), Object (copy), PrintChildrenFunction (copy), getChildren (copy)
	local v1 = p3 + 1
	
	if p2.maxDepth < v1 then
		return (PrintElementAsLeafFunction(getType(p1), p2))
	else
		local Props = p1.props
		
		return (PrintElementFunction(getType(p1), PrintPropsFunction(Array.sort(Array.filter(Object.keys(Props), function(p6): boolean
			-- upvalues: Props (copy)
			return p6 ~= "children" and Props[p6] ~= nil
		end)), p1.props, p2, Text .. p2.indent, v1, p4, p5), PrintChildrenFunction(getChildren(p1.props.children), p2, Text .. p2.indent, v1, p4, p5), p2, Text))
	end
end

local function test(p1)
	-- upvalues: ReactIsModule (copy)
	return p1 ~= nil and ReactIsModule.isElement(p1)
end

return {
	serialize = serialize,
	test = test,
	default = { serialize = serialize, test = test }
}