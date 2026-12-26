-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local Status = nil
local NewResult = require(script:FindFirstAncestor("ContactImporter").Parent.AppCommonLib).Signal.new()

return {
	getStatus = function()
		-- upvalues: Status (ref)
		return Status
	end,
	setStatus = function(Value)
		-- upvalues: Status (ref), NewResult (copy)
		Status = Value
		NewResult:fire(Value)
	end,
	statusChanged = NewResult
}