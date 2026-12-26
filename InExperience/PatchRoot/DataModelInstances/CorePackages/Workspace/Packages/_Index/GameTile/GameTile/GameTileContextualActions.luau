-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.6ms ]]

local GameTile = script:FindFirstAncestor("GameTile")
local Parent = GameTile.Parent
local CryoModule = require(Parent.Cryo)
local FoundationModule = require(Parent.Foundation)
local ReactModule = require(Parent.React)
local ResponsiveModule = require(Parent.Responsive)
local GameTileDirectActionModule = require(GameTile.GameTileDirectAction)
local GameTileOverflowMenuModule = require(GameTile.GameTileOverflowMenu)
local TileOverflowMenuItems = require(GameTile.GameTileConstants).TileOverflowMenuItems
local IconName = FoundationModule.Enums.IconName
local UseLastInputFunction = ResponsiveModule.useLastInput

local function countAvailableActions(AvailableMenuItems): number --[[ Line: 18 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: TileOverflowMenuItems (copy)
	local Count = 0
	
	for _, TileOverflowMenuItem in TileOverflowMenuItems do
		if AvailableMenuItems[TileOverflowMenuItem] then
			Count += 1
		end
	end
	return Count
end

return function(p1)
	-- upvalues: UseLastInputFunction (copy), TileOverflowMenuItems (copy), ResponsiveModule (copy), ReactModule (copy), GameTileDirectActionModule (copy), CryoModule (copy), IconName (copy), GameTileOverflowMenuModule (copy), countAvailableActions (copy)
	local UseLastInputResult = UseLastInputFunction()
	local AvailableMenuItems = p1.availableMenuItems
	if UseLastInputResult == ResponsiveModule.Input.Pointer and not p1.menuOpen and countAvailableActions(AvailableMenuItems) == 1 and p1.availableMenuItems[TileOverflowMenuItems.NotInterested] then
		return ReactModule.createElement(GameTileDirectActionModule, CryoModule.Dictionary.join(p1, {
			actionId = TileOverflowMenuItems.NotInterested,
			iconOverride = { name = IconName.X }
		}))
	else
		return ReactModule.createElement(GameTileOverflowMenuModule, p1)
	end
end