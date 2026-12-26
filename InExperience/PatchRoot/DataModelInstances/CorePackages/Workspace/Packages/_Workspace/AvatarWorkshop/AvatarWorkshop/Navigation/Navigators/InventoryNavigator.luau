-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.1ms ]]

local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local ScreensModule = require(AvatarWorkshop.Navigation.Screens)
local TabsNavigatorViewModule = require(AvatarWorkshop.Navigation.NavigatorViews.TabsNavigatorView)
local SlotsNavigatorViewModule = require(AvatarWorkshop.Navigation.NavigatorViews.SlotsNavigatorView)
local InventoryGridContainerModule = require(AvatarWorkshop.Components.Inventory.InventoryGrid.InventoryGridContainer)
local EmotesPageContainerModule = require(AvatarWorkshop.Components.Emotes.EmotesPageContainer)
local CreateInventoryPageRouteModule = require(script.Parent.createInventoryPageRoute)
local CreatePageGroupRouteModule = require(script.Parent.createPageGroupRoute)
local Inventory = ScreensModule.Inventory

return require(script.Parent.createPagesNavigator)(TabsNavigatorViewModule, {
	CreateInventoryPageRouteModule(Inventory.Avatars, InventoryGridContainerModule),
	CreatePageGroupRouteModule(Inventory.Body.Root, SlotsNavigatorViewModule, {
		CreateInventoryPageRouteModule(Inventory.Body.FullBody, InventoryGridContainerModule),
		CreateInventoryPageRouteModule(Inventory.Body.Head, InventoryGridContainerModule),
		CreateInventoryPageRouteModule(Inventory.Body.Hair, InventoryGridContainerModule),
		{
			[Inventory.Body.Skin] = { screen = require(script.Parent.SkinColorChipsNavigator) }
		}
	}),
	CreatePageGroupRouteModule(Inventory.Clothing.Root, SlotsNavigatorViewModule, {
		CreateInventoryPageRouteModule(Inventory.Clothing.Top, InventoryGridContainerModule),
		CreateInventoryPageRouteModule(Inventory.Clothing.Outterwear, InventoryGridContainerModule),
		CreateInventoryPageRouteModule(Inventory.Clothing.Bottom, InventoryGridContainerModule),
		CreateInventoryPageRouteModule(Inventory.Clothing.Shoes, InventoryGridContainerModule),
		CreateInventoryPageRouteModule(Inventory.Clothing.ClassicShirt, InventoryGridContainerModule),
		CreateInventoryPageRouteModule(Inventory.Clothing.ClassicPants, InventoryGridContainerModule),
		CreateInventoryPageRouteModule(Inventory.Clothing.ClassicTShirt, InventoryGridContainerModule)
	}),
	CreatePageGroupRouteModule(Inventory.Accessories.Root, SlotsNavigatorViewModule, {
		CreateInventoryPageRouteModule(Inventory.Accessories.Hat, InventoryGridContainerModule),
		CreateInventoryPageRouteModule(Inventory.Accessories.Face, InventoryGridContainerModule),
		CreateInventoryPageRouteModule(Inventory.Accessories.Neck, InventoryGridContainerModule),
		CreateInventoryPageRouteModule(Inventory.Accessories.Back, InventoryGridContainerModule),
		CreateInventoryPageRouteModule(Inventory.Accessories.Waist, InventoryGridContainerModule),
		CreateInventoryPageRouteModule(Inventory.Accessories.Shoulder, InventoryGridContainerModule),
		CreateInventoryPageRouteModule(Inventory.Accessories.Front, InventoryGridContainerModule),
		CreateInventoryPageRouteModule(Inventory.Accessories.Gear, InventoryGridContainerModule)
	}),
	CreatePageGroupRouteModule(Inventory.Animations.Root, SlotsNavigatorViewModule, {
		CreateInventoryPageRouteModule(Inventory.Animations.FullSet, InventoryGridContainerModule),
		CreateInventoryPageRouteModule(Inventory.Animations.Idle, InventoryGridContainerModule),
		CreateInventoryPageRouteModule(Inventory.Animations.Walk, InventoryGridContainerModule),
		CreateInventoryPageRouteModule(Inventory.Animations.Run, InventoryGridContainerModule),
		CreateInventoryPageRouteModule(Inventory.Animations.Jump, InventoryGridContainerModule),
		CreateInventoryPageRouteModule(Inventory.Animations.Fall, InventoryGridContainerModule),
		CreateInventoryPageRouteModule(Inventory.Animations.Climb, InventoryGridContainerModule),
		CreateInventoryPageRouteModule(Inventory.Animations.Swim, InventoryGridContainerModule)
	}),
	CreateInventoryPageRouteModule(Inventory.Emotes, EmotesPageContainerModule),
	CreatePageGroupRouteModule(Inventory.Makeup.Root, SlotsNavigatorViewModule, {
		CreateInventoryPageRouteModule(Inventory.Makeup.Looks, InventoryGridContainerModule),
		CreateInventoryPageRouteModule(Inventory.Makeup.Eyes, InventoryGridContainerModule),
		CreateInventoryPageRouteModule(Inventory.Makeup.Lips, InventoryGridContainerModule),
		CreateInventoryPageRouteModule(Inventory.Makeup.Face, InventoryGridContainerModule),
		CreateInventoryPageRouteModule(Inventory.Makeup.Eyelashes, InventoryGridContainerModule),
		CreateInventoryPageRouteModule(Inventory.Makeup.Eyebrows, InventoryGridContainerModule)
	})
}, { initialRouteName = Inventory.Body.Root })