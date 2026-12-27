local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local SlotsNavigatorViewModule = require(AvatarWorkshop.Navigation.NavigatorViews.SlotsNavigatorView)
local InventoryGridContainerModule = require(AvatarWorkshop.Components.Inventory.InventoryGrid.InventoryGridContainer)
local CreateInventoryPageRouteModule = require(script.Parent.createInventoryPageRoute)
local CreatePageGroupRouteModule = require(script.Parent.createPageGroupRoute)
local Inventory = require(AvatarWorkshop.Navigation.Screens).Inventory

return require(script.Parent.createPagesNavigator)(require(AvatarWorkshop.Navigation.NavigatorViews.TabsNavigatorView), {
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
	CreateInventoryPageRouteModule(Inventory.Emotes, (require(AvatarWorkshop.Components.Emotes.EmotesPageContainer))),
	CreatePageGroupRouteModule(Inventory.Makeup.Root, SlotsNavigatorViewModule, {
		CreateInventoryPageRouteModule(Inventory.Makeup.Looks, InventoryGridContainerModule),
		CreateInventoryPageRouteModule(Inventory.Makeup.Eyes, InventoryGridContainerModule),
		CreateInventoryPageRouteModule(Inventory.Makeup.Lips, InventoryGridContainerModule),
		CreateInventoryPageRouteModule(Inventory.Makeup.Face, InventoryGridContainerModule),
		CreateInventoryPageRouteModule(Inventory.Makeup.Eyelashes, InventoryGridContainerModule),
		CreateInventoryPageRouteModule(Inventory.Makeup.Eyebrows, InventoryGridContainerModule)
	})
}, { initialRouteName = Inventory.Body.Root })