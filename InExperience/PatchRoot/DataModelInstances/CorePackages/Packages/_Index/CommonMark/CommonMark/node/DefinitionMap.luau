-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.6ms ]]

local EscapingModule = require(script:FindFirstAncestor("CommonMark").internal.util.Escaping)
local Module = {}
Module.__index = Module

function Module.new(_type)
	-- upvalues: Module (copy)
	return (setmetatable({ _type = _type, _keys = {}, _definitions = {} }, Module))
end

local function putIfAbsentNormalized(p1, p2, p3)
	local Definition = p1._definitions[p2]
	
	if Definition == nil then
		table.insert(p1._keys, p2)
		p1._definitions[p2] = p3
		
		return nil
	else
		return Definition
	end
end

function Module:getType()
	return self._type
end

function Module:addAll(p1)
	for _, Key in ipairs(p1._keys) do
		local Definition = p1._definitions[Key]
		
		if self._definitions[Key] == nil then
			table.insert(self._keys, Key)
			self._definitions[Key] = Definition
		end
	end
end

function Module:putIfAbsent(p2, p3)
	-- upvalues: EscapingModule (copy)
	local NormalizeLabelContentResult = EscapingModule.normalizeLabelContent(p2)
	local Definition = self._definitions[NormalizeLabelContentResult]
	
	if Definition == nil then
		table.insert(self._keys, NormalizeLabelContentResult)
		self._definitions[NormalizeLabelContentResult] = p3
		
		return nil
	else
		return Definition
	end
end

function Module:get(p2)
	-- upvalues: EscapingModule (copy)
	local NormalizeLabelContentResult = EscapingModule.normalizeLabelContent(p2)
	
	return self._definitions[NormalizeLabelContentResult]
end

function Module:keySet()
	return table.clone(self._keys)
end

function Module:values()
	local Buffer = table.create(#self._keys)
	
	for i, Key in ipairs(self._keys) do
		Buffer[i] = self._definitions[Key]
	end
	return Buffer
end

return Module