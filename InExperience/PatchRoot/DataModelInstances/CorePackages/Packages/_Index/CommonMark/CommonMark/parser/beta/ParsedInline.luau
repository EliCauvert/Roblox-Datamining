-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local CommonMark = script:FindFirstAncestor("CommonMark")
local _ = require(CommonMark.node.Node)
local _ = require(CommonMark.parser.beta.Position)
local Module = {}
Module.__index = Module

function Module.none()
	return nil
end

function Module.of(_node, _position)
	-- upvalues: Module (copy)
	return (setmetatable({ _node = _node, _position = _position }, Module))
end

function Module.getNode(p1)
	return p1._node
end

function Module.getPosition(p1)
	return p1._position
end

return Module