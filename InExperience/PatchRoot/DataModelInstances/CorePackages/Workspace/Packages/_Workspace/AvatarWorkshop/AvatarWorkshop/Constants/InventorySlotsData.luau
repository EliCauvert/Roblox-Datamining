-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.0ms ]]

local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local FoundationModule = require(AvatarWorkshop.Parent.Foundation)
local ScreensModule = require(AvatarWorkshop.Navigation.Screens)
local IconName = FoundationModule.Enums.IconName
local Inventory = ScreensModule.Inventory

return {
	[Inventory.Body.FullBody] = {
		showsBody = true,
		placeholderIcon = IconName.PersonStanding
	},
	[Inventory.Body.Head] = {
		placeholderIcon = IconName.HeadBlank,
		equippedAssetTypes = { Enum.AvatarAssetType.DynamicHead }
	},
	[Inventory.Body.Hair] = { placeholderIcon = IconName.HeadFemale },
	[Inventory.Body.Skin] = {
		showsSkinColors = true,
		placeholderIcon = IconName.PaintBucket
	},
	[Inventory.Clothing.Top] = { placeholderIcon = IconName.Tshirt },
	[Inventory.Clothing.Outterwear] = { placeholderIcon = IconName.Jacket },
	[Inventory.Clothing.Bottom] = { placeholderIcon = IconName.Pants },
	[Inventory.Clothing.Shoes] = {
		placeholderIcon = IconName.Shoe,
		equippedAssetTypes = { Enum.AvatarAssetType.RightShoeAccessory }
	},
	[Inventory.Clothing.ClassicShirt] = { placeholderIcon = IconName.Shirt_2dText },
	[Inventory.Clothing.ClassicPants] = { placeholderIcon = IconName.Pants_2dText },
	[Inventory.Clothing.ClassicTShirt] = { placeholderIcon = IconName.Tshirt_2dText },
	[Inventory.Accessories.Hat] = { placeholderIcon = IconName.HatFedora },
	[Inventory.Accessories.Face] = { placeholderIcon = IconName.Glasses },
	[Inventory.Accessories.Neck] = { placeholderIcon = IconName.Necklace },
	[Inventory.Accessories.Back] = { placeholderIcon = IconName.ButterflyWings },
	[Inventory.Accessories.Waist] = { placeholderIcon = IconName.Belt },
	[Inventory.Accessories.Shoulder] = { placeholderIcon = IconName.Parrot },
	[Inventory.Accessories.Front] = { placeholderIcon = IconName.Purse },
	[Inventory.Accessories.Gear] = { placeholderIcon = IconName.Sword },
	[Inventory.Animations.FullSet] = {
		placeholderIcon = IconName.DotFramePersonStanding,
		equippedAssetTypes = { Enum.AvatarAssetType.IdleAnimation }
	},
	[Inventory.Animations.Idle] = { placeholderIcon = IconName.PersonStanding },
	[Inventory.Animations.Walk] = { placeholderIcon = IconName.PersonWalking },
	[Inventory.Animations.Run] = { placeholderIcon = IconName.PersonRunning },
	[Inventory.Animations.Jump] = { placeholderIcon = IconName.PersonJumping },
	[Inventory.Animations.Fall] = { placeholderIcon = IconName.PersonFalling },
	[Inventory.Animations.Climb] = { placeholderIcon = IconName.PersonClimbing },
	[Inventory.Animations.Swim] = { placeholderIcon = IconName.PersonSwimming },
	[Inventory.Makeup.Looks] = { placeholderIcon = IconName.TwoMakeupBrushes },
	[Inventory.Makeup.Eyes] = { placeholderIcon = IconName.EyeWithEyeliner },
	[Inventory.Makeup.Lips] = { placeholderIcon = IconName.Lips },
	[Inventory.Makeup.Face] = { placeholderIcon = IconName.HeadBlush },
	[Inventory.Makeup.Eyelashes] = { placeholderIcon = IconName.Eyelashes },
	[Inventory.Makeup.Eyebrows] = { placeholderIcon = IconName.Eyebrows }
}