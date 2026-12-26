-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local Module = {}
Module.__index = Module

function Module.new()
	-- upvalues: Module (copy)
	return (setmetatable({ passed = true, reasons = {} }, Module))
end

function Module:updateReasons(p1, List)
	if not p1 then
		table.insert(self.reasons, table.concat(List, "\n"))
		self.passed = false
	end
end

function Module:getFinalResults()
	if self.passed then
		return true
	else
		return false, self.reasons
	end
end

return Module