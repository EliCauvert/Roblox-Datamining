-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local AvatarExperienceControlBar = script:FindFirstAncestor("AvatarExperienceControlBar")
local ReactModule = require(AvatarExperienceControlBar.Parent.React)
local UseBaseControlBarPropsModule = require(AvatarExperienceControlBar.useBaseControlBarProps)
local BaseControlBarModule = require(AvatarExperienceControlBar.BaseControlBar)

return ReactModule.memo(function(p1)
	-- upvalues: UseBaseControlBarPropsModule (copy), ReactModule (copy), BaseControlBarModule (copy)
	return ReactModule.createElement(BaseControlBarModule, (UseBaseControlBarPropsModule(p1)))
end)