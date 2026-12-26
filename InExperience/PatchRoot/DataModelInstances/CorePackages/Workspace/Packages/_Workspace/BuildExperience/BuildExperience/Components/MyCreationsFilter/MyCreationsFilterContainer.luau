-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local ReactModule = require(script:FindFirstAncestor("BuildExperience").Parent.React)
local MyCreationsFilterViewModule = require(script.Parent.MyCreationsFilterView)
local UseMyCreationsFilterViewModelModule = require(script.Parent.useMyCreationsFilterViewModel)

return function(p1)
	-- upvalues: UseMyCreationsFilterViewModelModule (copy), ReactModule (copy), MyCreationsFilterViewModule (copy)
	return ReactModule.createElement(MyCreationsFilterViewModule, (UseMyCreationsFilterViewModelModule(p1)))
end