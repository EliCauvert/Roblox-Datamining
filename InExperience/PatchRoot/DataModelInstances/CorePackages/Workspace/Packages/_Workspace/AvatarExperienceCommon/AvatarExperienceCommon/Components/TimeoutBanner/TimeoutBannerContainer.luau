-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local ReactModule = require(script:FindFirstAncestor("AvatarExperienceCommon").Parent.React)
local UseTimeoutBannerPropsModule = require(script.Parent.useTimeoutBannerProps)
local TimeoutBannerModule = require(script.Parent.TimeoutBanner)

return ReactModule.memo(function(p1)
	-- upvalues: UseTimeoutBannerPropsModule (copy), ReactModule (copy), TimeoutBannerModule (copy)
	return ReactModule.createElement(TimeoutBannerModule, (UseTimeoutBannerPropsModule(p1)))
end)