-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local ReactModule = require(script:FindFirstAncestor("AvatarExperienceCommon").Parent.React)
local AdaptiveScrollingContextModule = require(script.Parent.AdaptiveScrollingContext)

return function()
	-- upvalues: ReactModule (copy), AdaptiveScrollingContextModule (copy)
	return ReactModule.useContext(AdaptiveScrollingContextModule)
end