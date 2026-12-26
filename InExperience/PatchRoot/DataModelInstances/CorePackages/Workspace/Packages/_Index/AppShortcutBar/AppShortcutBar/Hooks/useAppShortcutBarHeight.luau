-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.3ms ]]

local UseTokensFunction = require(script:FindFirstAncestor("AppShortcutBar").Parent.Foundation).Hooks.useTokens

return function()
	-- upvalues: UseTokensFunction (copy)
	return UseTokensFunction().Size.Size_1200
end