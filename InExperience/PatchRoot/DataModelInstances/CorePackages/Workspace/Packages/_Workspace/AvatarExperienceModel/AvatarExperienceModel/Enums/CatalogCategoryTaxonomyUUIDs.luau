-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.8ms ]]

local Parent = script:FindFirstAncestor("AvatarExperienceModel").Parent
local EnumerateModule = require(Parent.enumerate)
local AvatarExperienceFlagsModule = require(Parent.AvatarExperienceFlags)
local FFlagAXCatalogMakeupTaxonomy = AvatarExperienceFlagsModule.FFlagAXCatalogMakeupTaxonomy
local FFlagAXCatalogM41Props = AvatarExperienceFlagsModule.FFlagAXCatalogM41Props
local FFlagAXCatalogM41FullMasks = AvatarExperienceFlagsModule.FFlagAXCatalogM41FullMasks
local FFlagAXCatalogM41HandAndArm = AvatarExperienceFlagsModule.FFlagAXCatalogM41HandAndArm
local FFlagAXM41AllCategoriesToTaxonomy = AvatarExperienceFlagsModule.FFlagAXM41AllCategoriesToTaxonomy
local FFlagAXCatalogBackgroundsSupport = AvatarExperienceFlagsModule.FFlagAXCatalogBackgroundsSupport

return EnumerateModule(script.Name, {
	AllItems = if FFlagAXM41AllCategoriesToTaxonomy then "tZsUsd2BqGViQrJ9Vs3Wah" else nil,
	Body = if FFlagAXM41AllCategoriesToTaxonomy then "mwkR3QvDBVzYk4o9RAVVa2" else nil,
	FullBodies = if FFlagAXM41AllCategoriesToTaxonomy then "kfHzJwaNYM8s2CWRqYUhRa" else nil,
	Hair = if FFlagAXM41AllCategoriesToTaxonomy then "d6a7M7r9MMrpf7z7VxW9ZS" else nil,
	DynamicHeads = if FFlagAXM41AllCategoriesToTaxonomy then "s5NLP7BS9PRLKvUVca4XKg" else nil,
	ClassicHeads = if FFlagAXM41AllCategoriesToTaxonomy then "1JiaNPKxcc5RL2X6b4VQwv" else nil,
	ClassicFaces = if FFlagAXM41AllCategoriesToTaxonomy then "9atv5s8UMicJWBZXYMTjWH" else nil,
	Makeup = if FFlagAXCatalogMakeupTaxonomy then "dBM565GC3YYTdi9UKvr87Z" else nil,
	EyeMakeup = if FFlagAXCatalogMakeupTaxonomy then "1e7vNivWk2To6BdYJt5RGF" else nil,
	LipMakeup = if FFlagAXCatalogMakeupTaxonomy then "c3PEmGVddwsc6bKqtuR7rC" else nil,
	FaceMakeup = if FFlagAXCatalogMakeupTaxonomy then "tm9VSS61JdHJGtKvbjKa4D" else nil,
	Eyelashes = if FFlagAXCatalogMakeupTaxonomy then "4zqsNnG4Tp7xZThAEpv2dN" else nil,
	Eyebrows = if FFlagAXCatalogMakeupTaxonomy then "1cMbsG373EMD4ncRqGhtyZ" else nil,
	Backgrounds = if FFlagAXCatalogBackgroundsSupport then "ijFKKMZq6jV4gkJQC4v7L1" else nil,
	Props = if FFlagAXCatalogM41Props then "gCkG9kjqiv3Hfg4H3pkUoy" else nil,
	Clothing = "5G3bZScC9Hxp2D2EUtGSNm",
	Shirts = "pJ71PxerdfEuarTNRtSZYs",
	TShirts = "fLRqNzGqjX7MzcqeMro9hc",
	Sweaters = "31M6WgEMmyq9TTfk3pUUpZ",
	Jackets = "kPZpEVNdProGcqMbj1jDKJ",
	Pants = "1MvRtnnsy2FJWmkErSBxBa",
	DressesAndSkirts = "oSSCBSqkQPZu6HataAUAxB",
	Bodysuits = "u5jaNLyf2ZhvR95GS37ui5",
	Shorts = "etAPg889P243JyjdbZCXhw",
	Shoes = "uLRgNoJ1awZkhpVw9WyvKo",
	ClassicShirts = "2a2rf9qyeTd8W5iegK2Prc",
	ClassicTShirts = "43H35nJKHzCQM63q3wPaJG",
	ClassicPants = "49cFNAJWuwiJJVUSADG6DR",
	Accessories = if FFlagAXM41AllCategoriesToTaxonomy then "wNYJso48d1XnhMyFWT3oX3" else nil,
	HeadAccessories = if FFlagAXM41AllCategoriesToTaxonomy then "thukPQUFe5EHxRrtsgq43u" else nil,
	FaceAccessories = if FFlagAXM41AllCategoriesToTaxonomy then "b5rkQhGSfwhfTK177y6ERa" else nil,
	FullMasks = if FFlagAXCatalogM41FullMasks then "pdftcazVqwGjmgpC29ELFY" else nil,
	NeckAccessories = if FFlagAXM41AllCategoriesToTaxonomy then "tvckLAbtDAGwF9Y2sph2Ce" else nil,
	ShoulderAccessories = if FFlagAXM41AllCategoriesToTaxonomy then "8i1sggNTrxoN799hpRrR1S" else nil,
	HandAndArm = if FFlagAXCatalogM41HandAndArm then "gFxqvTwUAxkggrRJz3NPZg" else nil,
	FrontAccessories = if FFlagAXM41AllCategoriesToTaxonomy then "kj535RzJxHTCnXPBLo5KaE" else nil,
	BackAccessories = if FFlagAXM41AllCategoriesToTaxonomy then "7yGywzp5JeDsNjhXWJqSw3" else nil,
	WaistAccessories = if FFlagAXM41AllCategoriesToTaxonomy then "6jYQPDtkVwQZcKtvVpyYAN" else nil,
	Gear = if FFlagAXM41AllCategoriesToTaxonomy then "gUtxkR951g3VPgRkb5ay8u" else nil,
	Animations = if FFlagAXM41AllCategoriesToTaxonomy then "9fPpW3SJ6UkieQU5jJ4dgP" else nil,
	AnimationBundles = if FFlagAXM41AllCategoriesToTaxonomy then "whf6kUVBwk2xdwKUmRYN6G" else nil,
	Emotes = if FFlagAXM41AllCategoriesToTaxonomy then "ioNxAT977DFP2hMnAJbsbF" else nil
})