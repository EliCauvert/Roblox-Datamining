-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local AvatarSwitcher = script:FindFirstAncestor("AvatarSwitcher")
local ReactModule = require(AvatarSwitcher.Parent.React)
local OutfitsGridModule = require(AvatarSwitcher.Components.OutfitsGrid.OutfitsGrid)
local UseOutfitsGridPropsModule = require(AvatarSwitcher.Components.OutfitsGrid.useOutfitsGridProps)

return function()
	-- upvalues: UseOutfitsGridPropsModule (copy), ReactModule (copy), OutfitsGridModule (copy)
	return ReactModule.createElement(OutfitsGridModule, (UseOutfitsGridPropsModule()))
end