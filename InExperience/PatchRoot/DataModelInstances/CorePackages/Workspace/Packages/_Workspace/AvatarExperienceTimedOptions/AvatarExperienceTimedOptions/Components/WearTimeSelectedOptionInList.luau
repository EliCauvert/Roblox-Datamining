-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local Parent = script:FindFirstAncestor("AvatarExperienceTimedOptions").Parent
local UseWearTimeSelectedOptionViewModelModule = require(script.Parent.useWearTimeSelectedOptionViewModel)
local WearTimeSelectedOptionInListViewModule = require(script.Parent.WearTimeSelectedOptionInListView)
local _ = require(Parent.AvatarExperienceCommon)

return function(p1)
	-- upvalues: UseWearTimeSelectedOptionViewModelModule (copy), WearTimeSelectedOptionInListViewModule (copy)
	return WearTimeSelectedOptionInListViewModule((UseWearTimeSelectedOptionViewModelModule(p1)))
end