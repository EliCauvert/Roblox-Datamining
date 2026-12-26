-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local ReactModule = require(AvatarWorkshop.Parent.React)
local InventoryGridViewModule = require(AvatarWorkshop.Components.Inventory.InventoryGrid.InventoryGridView)
local ItemSlotsLayoutModule = require(AvatarWorkshop.Components.Layouts.ItemSlotsLayout)
local ScreensModule = require(AvatarWorkshop.Navigation.Screens)
local _ = require(script.Parent.EmotesPageTypes)

return function(p1)
	-- upvalues: ReactModule (copy), ItemSlotsLayoutModule (copy), ScreensModule (copy), InventoryGridViewModule (copy)
	return ReactModule.createElement(ItemSlotsLayoutModule, {
		slots = p1.slots,
		activeSlotIds = p1.activeSlotIds,
		onSlotActivated = p1.onSlotActivated,
		testId = `--avatar-workshop-slots-{ScreensModule.Inventory.Emotes}`
	}, {
		Grid = ReactModule.createElement(InventoryGridViewModule, p1.grid)
	})
end