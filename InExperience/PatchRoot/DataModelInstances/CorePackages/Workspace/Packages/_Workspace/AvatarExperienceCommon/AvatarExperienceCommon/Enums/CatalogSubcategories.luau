-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.1ms ]]

local Parent = script:FindFirstAncestor("AvatarExperienceCommon").Parent
local EnumerateModule = require(Parent.enumerate)
local AvatarExperienceFlagsModule = require(Parent.AvatarExperienceFlags)
local FFlagAXCatalogM41Props = AvatarExperienceFlagsModule.FFlagAXCatalogM41Props
local FFlagAXCatalogM41HandAndArm = AvatarExperienceFlagsModule.FFlagAXCatalogM41HandAndArm
local FFlagAXFixHandAndArmWidgetApiContext = AvatarExperienceFlagsModule.FFlagAXFixHandAndArmWidgetApiContext

return EnumerateModule(script.Name, {
	Featured = "Featured",
	Limited = "Limited",
	Community = "Community",
	Premium = "Premium",
	Shirts = "Shirts",
	TShirts = "TShirts",
	Sweaters = "Sweaters",
	Jackets = "Jackets",
	Pants = "Pants",
	DressesAndSkirts = "DressSkirt",
	Shorts = "Shorts",
	Shoes = "Shoes",
	ClassicShirts = "Classic Shirts",
	ClassicTShirts = "Classic T-Shirts",
	ClassicPants = "Classic Pants",
	Bodysuits = "Bodysuits",
	Hats = "Hats",
	Face = "Face",
	FullMasks = if AvatarExperienceFlagsModule.FFlagAXCatalogM41FullMasks then "Full Masks" else nil,
	Neck = "Neck",
	Shoulder = "Shoulder",
	HandAndArm = if FFlagAXCatalogM41HandAndArm then if FFlagAXFixHandAndArmWidgetApiContext then "Hand And Arm" else "Hand & Arm" else nil,
	Front = "Front",
	Back = "Back",
	Waist = "Waist",
	Gear = "Gear",
	FullBodies = "Full Bodies",
	Heads = "Heads",
	Hair = "Hair",
	MakeupLooks = "Makeup Looks",
	EyeMakeup = "Eye Makeup",
	FaceMakeup = "Face Makeup",
	LipMakeup = "Lip Makeup",
	Eyelashes = "Eyelashes",
	Eyebrows = "Eyebrows",
	AnimationBundles = "AnimationBundles",
	Emotes = "Emotes",
	Props = if FFlagAXCatalogM41Props then "Props" else nil
})