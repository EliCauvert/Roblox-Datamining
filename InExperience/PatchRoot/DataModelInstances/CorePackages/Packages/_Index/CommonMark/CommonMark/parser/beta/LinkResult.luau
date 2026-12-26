-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.6ms ]]

local CommonMark = script:FindFirstAncestor("CommonMark")
local _ = require(CommonMark.node.Node)
local _ = require(CommonMark.parser.beta.Position)
local Module = {}
Module.__index = Module
Module.Type = table.freeze({ WRAP = "WRAP", REPLACE = "REPLACE" })

local function new(_type, Node, Position) --[[ Line: 42 | Recovered 2 calls inlined by the compiler ]]
	-- upvalues: Module (copy)
	return (setmetatable({
		_includeMarker = false,
		_type = _type,
		_node = Node,
		_position = Position
	}, Module))
end

function Module.none()
	return nil
end

function Module.wrapTextIn(Node, Position)
	-- upvalues: Module (copy), new (copy)
	return new(Module.Type.WRAP, Node, Position)
end

function Module.replaceWith(Node, Position)
	-- upvalues: Module (copy), new (copy)
	return new(Module.Type.REPLACE, Node, Position)
end

function Module.includeMarker(p1)
	p1._includeMarker = true
	
	return p1
end

function Module.getType(p1)
	return p1._type
end

function Module.getNode(p1)
	return p1._node
end

function Module.getPosition(p1)
	return p1._position
end

function Module.isIncludeMarker(p1)
	return p1._includeMarker
end

return Module