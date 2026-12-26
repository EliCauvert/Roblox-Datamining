-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local NewResult = require(script:FindFirstAncestor("ServerDrivenUi").Parent.AppCommonLib).Signal.new()

return {
	switchTab = function(p1, p2)
		-- upvalues: NewResult (copy)
		NewResult:fire(p1, p2)
	end,
	connect = function(p1)
		-- upvalues: NewResult (copy)
		return NewResult:connect(p1)
	end
}