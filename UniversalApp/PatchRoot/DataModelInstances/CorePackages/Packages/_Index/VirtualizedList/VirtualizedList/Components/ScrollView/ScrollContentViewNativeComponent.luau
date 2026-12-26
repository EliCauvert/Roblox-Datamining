-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local Parent = script.Parent.Parent.Parent.Parent
local LuauPolyfillModule = require(Parent.LuauPolyfill)
local Array = LuauPolyfillModule.Array
local Object = LuauPolyfillModule.Object
local ReactModule = require(Parent.React)
local Change = ReactModule.Change
local ScrollContentViewNativeComponent = ReactModule.Component:extend("ScrollContentViewNativeComponent")

function ScrollContentViewNativeComponent.init(p1, Props)
	p1.props = Props
end

function ScrollContentViewNativeComponent.render(p1)
	-- upvalues: Array (copy), Object (copy), Change (copy), ReactModule (copy)
	local ReduceResult = if Array.isArray(p1.props.style) then Array.reduce(p1.props.style, function(p2, p3)
		-- upvalues: Object (upval)
		return Object.assign(p2, p3)
	end, {}) else p1.props.style
	local RCTScrollContentView = Object.assign({
		Name = "RCTScrollContentView",
		[Change.AbsoluteSize] = p1.props.onLayout,
		BorderSizePixel = 0,
		Size = UDim2.new(1, 0, 1, 0)
	}, if p1.props.AutomaticSize then { AutomaticSize = p1.props.AutomaticSize } else nil, ReduceResult)
	
	return ReactModule.createElement("Frame", RCTScrollContentView, p1.props.children)
end

return ScrollContentViewNativeComponent