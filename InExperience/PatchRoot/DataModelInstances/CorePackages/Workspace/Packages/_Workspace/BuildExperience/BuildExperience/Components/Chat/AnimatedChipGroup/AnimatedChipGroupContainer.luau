-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local ReactModule = require(script:FindFirstAncestor("BuildExperience").Parent.React)
local AnimatedChipGroupViewModule = require(script.Parent.AnimatedChipGroupView)
local UseAnimatedChipGroupViewModelModule = require(script.Parent.useAnimatedChipGroupViewModel)

return function(p1)
	-- upvalues: UseAnimatedChipGroupViewModelModule (copy), ReactModule (copy), AnimatedChipGroupViewModule (copy)
	return ReactModule.createElement(AnimatedChipGroupViewModule, (UseAnimatedChipGroupViewModelModule(p1)))
end