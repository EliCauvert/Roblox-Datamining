-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local NewResult = require(script:FindFirstAncestor("SocialServerDrivenUi").Parent.AppCommonLib).Signal.new()

return {
	requestOpen = function(p1)
		-- upvalues: NewResult (copy)
		NewResult:fire(p1)
	end,
	subscribe = function(p1)
		-- upvalues: NewResult (copy)
		return NewResult:connect(p1)
	end
}