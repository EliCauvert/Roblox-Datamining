-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local Module = {}
Module.__index = Module

function Module.new(Tbl)
	-- upvalues: Module (copy)
	return (setmetatable({ _privateValues = table.clone(Tbl) }, Module))
end

function Module:GetItem(p1)
	return self._privateValues[p1]
end

function Module:SetItem(p1, p2)
	self._privateValues[p1] = p2
end

function Module:Flush() end

function Module:_DeepEquals(List): boolean
	for i, Value in List do
		if self._privateValues[i] ~= Value then
			return false
		end
	end
	return true
end

return Module