-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local ReactModule = require(script:FindFirstAncestor("AvatarExperienceSlotBasedEditor").Parent.React)
local InventorySearchTopBarViewModule = require(script.Parent.InventorySearchTopBarView)
local UseInventorySearchTopBarViewModelModule = require(script.Parent.useInventorySearchTopBarViewModel)

return function()
	-- upvalues: UseInventorySearchTopBarViewModelModule (copy), ReactModule (copy), InventorySearchTopBarViewModule (copy)
	return ReactModule.createElement(InventorySearchTopBarViewModule, (UseInventorySearchTopBarViewModelModule()))
end