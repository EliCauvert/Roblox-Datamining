-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local Module = {}
Module.__index = Module

function Module.new()
	-- upvalues: Module (copy)
	return (setmetatable({ _lineCount = 0, _sb = {} }, Module))
end

function Module.newString(p1)
	-- upvalues: Module (copy)
	return (setmetatable({ _lineCount = 0, _sb = { p1 } }, Module))
end

function Module:add(p1)
	if self._lineCount ~= 0 then
		table.insert(self._sb, "\n")
	end
	table.insert(self._sb, p1)
	self._lineCount += 1
end

function Module:getString(): string
	return table.concat(self._sb)
end

return Module