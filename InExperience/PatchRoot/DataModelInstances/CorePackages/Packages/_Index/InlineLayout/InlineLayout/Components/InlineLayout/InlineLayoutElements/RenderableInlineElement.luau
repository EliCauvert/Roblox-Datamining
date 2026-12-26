-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.6ms ]]

local Parent = script:FindFirstAncestor("Components").Parent
local Parent1 = Parent.Parent
local ReactModule = require(Parent1.React)
local DashModule = require(Parent1.Dash)
local InlineElementTypeModule = require(Parent.Utils.InlineElementType)
local JoinFunction = DashModule.join
local Module = {}
Module.__index = Module
Module.__type = InlineElementTypeModule

function Module.new(Element, Props, p1)
	-- upvalues: Module (copy), DashModule (copy)
	local Meta = setmetatable({}, Module)
	Meta.props = Props
	Meta.mapProps = p1 or DashModule.identity
	Meta.Element = Element
	
	return Meta
end

function Module:getWidth()
	return self.props.Size.Width.Offset
end

function Module:split()
	-- upvalues: Module (copy), JoinFunction (copy)
	return Module.new(self.Element, JoinFunction(self.props))
end

function Module:render(Id, LayoutOrder)
	-- upvalues: ReactModule (copy), DashModule (copy)
	return ReactModule.createElement(self.Element, self.mapProps(DashModule.assign(self.props, {
		id = Id,
		key = tostring(LayoutOrder),
		LayoutOrder = LayoutOrder
	})))
end

return Module