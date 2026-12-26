-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local Parent = script:FindFirstAncestor("AvatarExperienceTimedOptions").Parent
local UseWearTimeSelectedOptionViewModelModule = require(script.Parent.useWearTimeSelectedOptionViewModel)
local WearTimeSelectedOptionViewModule = require(script.Parent.WearTimeSelectedOptionView)
local _ = require(Parent.AvatarExperienceCommon)

return function(p1)
	-- upvalues: UseWearTimeSelectedOptionViewModelModule (copy), WearTimeSelectedOptionViewModule (copy)
	return WearTimeSelectedOptionViewModule((UseWearTimeSelectedOptionViewModelModule(p1)))
end