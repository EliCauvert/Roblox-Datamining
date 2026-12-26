-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.3ms ]]

local UseIsWideModeFunction = require(script:FindFirstAncestor("SocialTabsPage").Parent.SocialCommon).Hooks.useIsWideMode

return function(): number
	-- upvalues: UseIsWideModeFunction (copy)
	return if UseIsWideModeFunction() then 50 else 25
end