-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local ScreensModule = require(AvatarWorkshop.Navigation.Screens)
local InventoryPagesDataModule = require(AvatarWorkshop.Constants.InventoryPagesData)
local WorkshopNavigatorViewModule = require(AvatarWorkshop.Navigation.NavigatorViews.WorkshopNavigatorView)

return require(script.Parent.createPagesNavigator)(WorkshopNavigatorViewModule, {
	{
		[ScreensModule.Workshop.YourAvatars] = {
			screen = require(AvatarWorkshop.Components.Inventory.InventoryGrid.InventoryGridContainer),
			params = {
				pageData = InventoryPagesDataModule[ScreensModule.Inventory.Avatars]
			},
			navigationOptions = {
				actionBar = require(AvatarWorkshop.Components.ActionBars.YourAvatarsActionBar)
			}
		}
	},
	{
		[ScreensModule.Workshop.Customize] = {
			screen = require(script.Parent.InventoryNavigator),
			navigationOptions = {
				actionBar = require(AvatarWorkshop.Components.ActionBars.CustomizeActionBar)
			}
		}
	}
})