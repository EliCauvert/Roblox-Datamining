-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local FoundationModule = require(script:FindFirstAncestor("AvatarExperienceCommon").Parent.Foundation)
local _ = require(script.Parent.BackgroundHighlight)
local UseTokensFunction = FoundationModule.Hooks.useTokens

return function(p1)
	-- upvalues: UseTokensFunction (copy)
	return {
		ZIndex = p1.ZIndex or 0,
		highlightColor = UseTokensFunction().Color.Surface.Surface_100
	}
end