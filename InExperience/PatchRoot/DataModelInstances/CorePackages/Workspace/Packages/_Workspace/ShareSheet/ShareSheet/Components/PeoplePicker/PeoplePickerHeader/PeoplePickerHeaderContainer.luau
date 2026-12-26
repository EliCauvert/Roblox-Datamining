-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local ReactModule = require(script:FindFirstAncestor("ShareSheet").Parent.React)
local PeoplePickerHeaderViewModule = require(script.Parent.PeoplePickerHeaderView)
local UsePeoplePickerHeaderViewModelModule = require(script.Parent.usePeoplePickerHeaderViewModel)

return function(p1)
	-- upvalues: UsePeoplePickerHeaderViewModelModule (copy), ReactModule (copy), PeoplePickerHeaderViewModule (copy)
	return ReactModule.createElement(PeoplePickerHeaderViewModule, (UsePeoplePickerHeaderViewModelModule(p1)))
end