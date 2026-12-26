-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local ReactModule = require(script:FindFirstAncestor("AvatarExperienceCommon").Parent.React)
local BackgroundHighlightModule = require(script.Parent.BackgroundHighlight)
local UseBackgroundHighlightPropsModule = require(script.Parent.useBackgroundHighlightProps)

return function(p1)
	-- upvalues: UseBackgroundHighlightPropsModule (copy), ReactModule (copy), BackgroundHighlightModule (copy)
	return ReactModule.createElement(BackgroundHighlightModule, (UseBackgroundHighlightPropsModule(p1)))
end