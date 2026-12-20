local Parent = script.Parent.Parent.Parent
local LuauPolyfillModule = require(Parent.LuauPolyfill)
local Array = LuauPolyfillModule.Array
local Object = LuauPolyfillModule.Object
local _ = require(script.Parent.Parent.Types)
local MarkupModule = require(script.Parent.lib.markup)
local PrintChildrenFunction = MarkupModule.printChildren
local PrintElementFunction = MarkupModule.printElement
local PrintElementAsLeafFunction = MarkupModule.printElementAsLeaf
local PrintPropsFunction = MarkupModule.printProps
local ReactTestJson = require(Parent.Symbol).for_("react.test.json")

local function getPropKeys(p1)
	-- upvalues: Array (copy), Object (copy)
	local Props = p1.props
	
	return if Props == nil then {} else Array.sort(Array.filter(Object.keys(Props), function(p2): boolean
		-- upvalues: Props (copy)
		return Props[p2] ~= nil
	end))
end

local function serialize(p1, p2, Text, p3: number, p4, p5)
	-- upvalues: PrintElementAsLeafFunction (copy), PrintElementFunction (copy), PrintPropsFunction (copy), getPropKeys (copy), PrintChildrenFunction (copy)
	local v1 = p3 + 1
	
	return if p2.maxDepth < v1 then PrintElementAsLeafFunction(p1.type, p2) else PrintElementFunction(p1.type, if p1.props == nil then "" else PrintPropsFunction(getPropKeys(p1), p1.props, p2, Text .. p2.indent, v1, p4, p5), if p1.children == nil then "" else PrintChildrenFunction(p1.children, p2, Text .. p2.indent, v1, p4, p5), p2, Text)
end

local function test(p1): boolean
	-- upvalues: ReactTestJson (copy)
	return typeof(p1) == "table" and p1["$$typeof"] == ReactTestJson
end

return {
	serialize = serialize,
	test = test,
	default = { serialize = serialize, test = test }
}