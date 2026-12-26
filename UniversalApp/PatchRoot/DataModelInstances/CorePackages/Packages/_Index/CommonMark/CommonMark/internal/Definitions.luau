-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local _ = require(script:FindFirstAncestor("CommonMark").node.DefinitionMap)
local Module = {}
Module.__index = Module

function Module.new()
	-- upvalues: Module (copy)
	return (setmetatable({ _definitionsByType = {} }, Module))
end

function Module:addDefinitions(p1)
	local Map = self:getMap(p1:getType())
	
	if Map == nil then
		self._definitionsByType[p1:getType()] = p1
	else
		Map:addAll(p1)
	end
end

function Module:getDefinition(p1, p2)
	local Map = self:getMap(p1)
	
	if Map == nil then
		return nil
	else
		return Map:get(p2)
	end
end

function Module:getMap(Type)
	return self._definitionsByType[Type]
end

return Module