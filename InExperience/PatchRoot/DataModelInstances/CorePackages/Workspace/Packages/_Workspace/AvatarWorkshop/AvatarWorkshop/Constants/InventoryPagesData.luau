-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.2ms ]]

local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local AvatarExperienceModelModule = require(AvatarWorkshop.Parent.AvatarExperienceModel)
local ScreensModule = require(AvatarWorkshop.Navigation.Screens)
local _ = require(AvatarWorkshop.Constants.TileShape)
local FocusType = AvatarExperienceModelModule.Enums.FocusType
local InventoryOutfitType = AvatarExperienceModelModule.Enums.InventoryOutfitType

return {
	[ScreensModule.Inventory.Avatars] = {
		tileShape = "Tall",
		showTitles = true,
		outfitInventoryTypes = { InventoryOutfitType.Avatar }
	},
	[ScreensModule.Inventory.Body.FullBody] = { outfitInventoryTypes = { InventoryOutfitType.Body } },
	[ScreensModule.Inventory.Body.Head] = {
		outfitInventoryTypes = { InventoryOutfitType.DynamicHead },
		focusType = FocusType.Head
	},
	[ScreensModule.Inventory.Body.Hair] = {
		focusPadding = 1.7,
		assetTypes = { Enum.AvatarAssetType.HairAccessory },
		focusType = FocusType.Head
	},
	[ScreensModule.Inventory.Clothing.Top] = {
		assetTypes = {
			Enum.AvatarAssetType.TShirtAccessory,
			Enum.AvatarAssetType.ShirtAccessory,
			Enum.AvatarAssetType.SweaterAccessory
		},
		focusType = FocusType.Arms
	},
	[ScreensModule.Inventory.Clothing.Outterwear] = {
		assetTypes = { Enum.AvatarAssetType.JacketAccessory },
		focusType = FocusType.Arms
	},
	[ScreensModule.Inventory.Clothing.Bottom] = {
		assetTypes = {
			Enum.AvatarAssetType.PantsAccessory,
			Enum.AvatarAssetType.ShortsAccessory,
			Enum.AvatarAssetType.DressSkirtAccessory
		},
		focusType = FocusType.Legs
	},
	[ScreensModule.Inventory.Clothing.Shoes] = {
		outfitInventoryTypes = { InventoryOutfitType.Shoes },
		focusType = FocusType.Legs
	},
	[ScreensModule.Inventory.Clothing.ClassicShirt] = {
		assetTypes = { Enum.AvatarAssetType.Shirt },
		focusType = FocusType.Arms
	},
	[ScreensModule.Inventory.Clothing.ClassicPants] = {
		assetTypes = { Enum.AvatarAssetType.Pants },
		focusType = FocusType.Legs
	},
	[ScreensModule.Inventory.Clothing.ClassicTShirt] = {
		assetTypes = { Enum.AvatarAssetType.TShirt },
		focusType = FocusType.Arms
	},
	[ScreensModule.Inventory.Accessories.Hat] = {
		focusPadding = 1.7,
		assetTypes = { Enum.AvatarAssetType.Hat },
		focusType = FocusType.Head
	},
	[ScreensModule.Inventory.Accessories.Face] = {
		focusPadding = 1.7,
		assetTypes = { Enum.AvatarAssetType.FaceAccessory },
		focusType = FocusType.Face
	},
	[ScreensModule.Inventory.Accessories.Neck] = {
		assetTypes = { Enum.AvatarAssetType.NeckAccessory },
		focusType = FocusType.Neck
	},
	[ScreensModule.Inventory.Accessories.Back] = {
		focusPadding = 1.3,
		assetTypes = { Enum.AvatarAssetType.BackAccessory },
		focusType = FocusType.Arms
	},
	[ScreensModule.Inventory.Accessories.Waist] = {
		focusPadding = 1.3,
		assetTypes = { Enum.AvatarAssetType.WaistAccessory },
		focusType = FocusType.Waist
	},
	[ScreensModule.Inventory.Accessories.Shoulder] = {
		assetTypes = { Enum.AvatarAssetType.ShoulderAccessory },
		focusType = FocusType.Shoulders
	},
	[ScreensModule.Inventory.Accessories.Front] = {
		assetTypes = { Enum.AvatarAssetType.FrontAccessory },
		focusType = FocusType.Arms
	},
	[ScreensModule.Inventory.Accessories.Gear] = {
		assetTypes = { Enum.AvatarAssetType.Gear },
		focusType = FocusType.Arms
	},
	[ScreensModule.Inventory.Animations.FullSet] = {
		focusPadding = 0.95,
		outfitInventoryTypes = { InventoryOutfitType.Animations }
	},
	[ScreensModule.Inventory.Animations.Idle] = {
		focusPadding = 0.95,
		assetTypes = { Enum.AvatarAssetType.IdleAnimation }
	},
	[ScreensModule.Inventory.Animations.Walk] = {
		focusPadding = 0.95,
		assetTypes = { Enum.AvatarAssetType.WalkAnimation }
	},
	[ScreensModule.Inventory.Animations.Run] = {
		focusPadding = 0.95,
		assetTypes = { Enum.AvatarAssetType.RunAnimation }
	},
	[ScreensModule.Inventory.Animations.Jump] = {
		focusPadding = 0.95,
		assetTypes = { Enum.AvatarAssetType.JumpAnimation }
	},
	[ScreensModule.Inventory.Animations.Fall] = {
		focusPadding = 0.95,
		assetTypes = { Enum.AvatarAssetType.FallAnimation }
	},
	[ScreensModule.Inventory.Animations.Climb] = {
		focusPadding = 0.95,
		assetTypes = { Enum.AvatarAssetType.ClimbAnimation }
	},
	[ScreensModule.Inventory.Animations.Swim] = {
		focusPadding = 0.95,
		assetTypes = { Enum.AvatarAssetType.SwimAnimation }
	},
	[ScreensModule.Inventory.Emotes] = {
		focusPadding = 0.95,
		assetTypes = { Enum.AvatarAssetType.EmoteAnimation }
	},
	[ScreensModule.Inventory.Makeup.Looks] = {
		outfitInventoryTypes = {
			InventoryOutfitType.CreatedMakeup,
			InventoryOutfitType.PurchasedMakeup
		},
		focusType = FocusType.Face
	},
	[ScreensModule.Inventory.Makeup.Eyes] = {
		assetTypes = { Enum.AvatarAssetType.EyeMakeup },
		focusType = FocusType.Face
	},
	[ScreensModule.Inventory.Makeup.Lips] = {
		assetTypes = { Enum.AvatarAssetType.LipMakeup },
		focusType = FocusType.Face
	},
	[ScreensModule.Inventory.Makeup.Face] = {
		assetTypes = { Enum.AvatarAssetType.FaceMakeup },
		focusType = FocusType.Face
	},
	[ScreensModule.Inventory.Makeup.Eyelashes] = {
		assetTypes = { Enum.AvatarAssetType.EyelashAccessory },
		focusType = FocusType.Face
	},
	[ScreensModule.Inventory.Makeup.Eyebrows] = {
		assetTypes = { Enum.AvatarAssetType.EyebrowAccessory },
		focusType = FocusType.Face
	}
}