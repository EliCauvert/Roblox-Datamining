-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local ReactModule = require(script:FindFirstAncestor("AvatarExperienceInspectAndBuy").Parent.React)
local SelectableItemCardRowViewModule = require(script.Parent.SelectableItemCardRowView)
local UseSelectableRowViewModelModule = require(script.Parent.useSelectableRowViewModel)

return function(p1)
	-- upvalues: UseSelectableRowViewModelModule (copy), ReactModule (copy), SelectableItemCardRowViewModule (copy)
	return ReactModule.createElement(SelectableItemCardRowViewModule, (UseSelectableRowViewModelModule(p1)))
end