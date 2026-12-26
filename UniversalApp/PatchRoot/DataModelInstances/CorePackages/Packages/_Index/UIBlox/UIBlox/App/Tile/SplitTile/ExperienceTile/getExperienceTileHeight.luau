-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local Parent = script.Parent
local _ = require(Parent.Parent.Parent.Parent.Style.StyleTypes)
local _ = require(Parent.Constants)
local _ = require(Parent.Enum.AspectRatioMode)
local GetExperienceTileRelativeHeightModule = require(Parent.getExperienceTileRelativeHeight)

return function(p1, Scale, p2, p3, p4, p5): number
	-- upvalues: GetExperienceTileRelativeHeightModule (copy)
	local ExperienceTileRelativeHeightModule = GetExperienceTileRelativeHeightModule(p1, p2, p3, p4, p5)
	
	return (math.floor(Scale * ExperienceTileRelativeHeightModule.Scale + ExperienceTileRelativeHeightModule.Offset))
end