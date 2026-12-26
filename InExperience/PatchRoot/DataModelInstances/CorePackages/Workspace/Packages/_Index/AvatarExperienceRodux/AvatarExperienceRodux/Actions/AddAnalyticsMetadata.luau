-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local Parent = script:FindFirstAncestor("AvatarExperienceRodux").Parent
local MakeActionCreatorFunction = require(Parent.Rodux).makeActionCreator
local _ = require(Parent.AvatarExperienceModel)

return MakeActionCreatorFunction(script.Name, function(Metadata)
	return { metadata = Metadata }
end)