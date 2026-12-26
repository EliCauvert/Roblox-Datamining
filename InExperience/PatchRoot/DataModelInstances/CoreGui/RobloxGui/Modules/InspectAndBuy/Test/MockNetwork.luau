-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 5.0ms ]]

local CorePackages = game:GetService("CorePackages")
local CryoModule = require(CorePackages.Packages.Cryo)
local PromiseModule = require(CorePackages.Packages.Promise)
local PlayabilityStatusEnum = require(CorePackages.Workspace.Packages.DiscoveryTypes).PlayabilityStatusEnum
local Map = {
	[1] = {
		id = 100425207,
		name = "Reinforced Wizard",
		assetType = { id = 8, name = "Hat" }
	},
	[2] = {
		id = 2510238627,
		name = "Rthro Run",
		assetType = { id = 53, name = "Run Animation" }
	},
	[3] = {
		id = 2807164805,
		name = "Mech Golem - Head",
		assetType = { id = 17, name = "Head" }
	}
}
local Data = {
	data = {
		[1] = {
			id = 451,
			name = "test name",
			description = "test description",
			bundleType = "testBundleType",
			items = {
				[1] = { owned = false, id = 2510230574, name = "test asset name" },
				[2] = {
					owned = false,
					id = 2510233257,
					name = "test asset name 2"
				},
				[3] = {
					owned = false,
					type = "UserOutfit",
					id = 2510233258,
					name = "Outfit"
				}
			},
			creator = { id = 1, name = "test creator name" },
			product = { id = 480872498, isForSale = true, priceInRobux = 250 }
		}
	}
}
local HumanoidDescription = Instance.new("HumanoidDescription")
HumanoidDescription.HatAccessory = 1
HumanoidDescription.LeftArm = 2
HumanoidDescription.ClimbAnimation = 3
HumanoidDescription.BodyTypeScale = 0.3
HumanoidDescription.LeftLegColor = Color3.new(0, 0, 0)
HumanoidDescription.GraphicTShirt = 4
local HumanoidDescription1 = Instance.new("HumanoidDescription")
HumanoidDescription1:SetEmotes({ Wave = { 1 }, Laugh = { 2 }, Cheer = { 3 } })
local HumanoidDescription2 = Instance.new("HumanoidDescription")
local Config = { assetId = 123, userId = 401784814, created = "" }
local TestNameInfo = {
	Name = "test name",
	Description = "test description",
	PriceInRobux = 100,
	AssetId = 100425207,
	AssetTypeId = 8,
	ProductId = 18929548,
	Creator = { Id = 1, Name = "TEST CREATOR" }
}
local Config1 = {
	Owned = true,
	IsPurchasable = false,
	Id = 100425207,
	ItemType = "Asset"
}
local Config2 = {
	purchasable = false,
	reason = "InsufficientFunds",
	price = 200,
	assetId = 10
}
local Data1 = {
	universeId = 13,
	isPlayable = true,
	playabilityStatus = PlayabilityStatusEnum.Playable
}
local FakenameInfo = { name = "fakename", id = 13, rootPlaceId = 17 }

local function getRobloxProductInfo(AssetId)
	-- upvalues: CryoModule (copy), TestNameInfo (copy), PromiseModule (copy)
	return PromiseModule.resolve((CryoModule.Dictionary.join(TestNameInfo, { AssetId = AssetId })))
end

local function getProductInfo(AssetId)
	-- upvalues: CryoModule (copy), TestNameInfo (copy), PromiseModule (copy)
	local JoinResult = CryoModule.Dictionary.join(TestNameInfo, { AssetId = AssetId })
	JoinResult.Creator.Id = 2
	
	return PromiseModule.resolve(JoinResult)
end

local function getItemDetails(Id, ItemType)
	-- upvalues: CryoModule (copy), Config1 (copy), PromiseModule (copy)
	return PromiseModule.resolve((CryoModule.Dictionary.join(Config1, { Id = Id, ItemType = ItemType })))
end

local function getBatchItemDetails(Ids)
	-- upvalues: CryoModule (copy), Config1 (copy), PromiseModule (copy)
	local JoinResults = {}
	
	for _, Id in ipairs(Ids) do
		table.insert(JoinResults, CryoModule.Dictionary.join(Config1, { Id = Id }))
	end
	return PromiseModule.resolve(JoinResults)
end

local Config3 = { data = { { assetId = 17, creatingUniverseId = 13 } } }

local function getVersionInfo(AssetId)
	-- upvalues: CryoModule (copy), Config3 (copy), PromiseModule (copy)
	return PromiseModule.resolve((CryoModule.Dictionary.join(Config3, { AssetId = AssetId })))
end

local function getExperiencePlayability(UniverseId)
	-- upvalues: CryoModule (copy), Data1 (copy), PromiseModule (copy)
	return PromiseModule.resolve({
		(CryoModule.Dictionary.join(Data1, { universeId = UniverseId }))
	})
end

local function getExperienceInfo(Id)
	-- upvalues: CryoModule (copy), FakenameInfo (copy), PromiseModule (copy)
	return PromiseModule.resolve({
		data = { (CryoModule.Dictionary.join(FakenameInfo, { id = Id })) }
	})
end

local function getAssetBundles(_)
	-- upvalues: PromiseModule (copy), Data (copy)
	return PromiseModule.resolve(Data)
end

local function getPlayerName(_)
	-- upvalues: PromiseModule (copy)
	return PromiseModule.resolve("TEST")
end

local function createFavoriteForAsset(_)
	-- upvalues: PromiseModule (copy)
	return PromiseModule.resolve()
end

local function createFavoriteForBundle(_)
	-- upvalues: PromiseModule (copy)
	return PromiseModule.resolve()
end

local function deleteFavoriteForAsset(_)
	-- upvalues: PromiseModule (copy)
	return PromiseModule.resolve()
end

local function deleteFavoriteForBundle(_)
	-- upvalues: PromiseModule (copy)
	return PromiseModule.resolve()
end

local function getAssetFavoriteCount(_)
	-- upvalues: PromiseModule (copy)
	return PromiseModule.resolve(120)
end

local function getBundleFavoriteCount(_)
	-- upvalues: PromiseModule (copy)
	return PromiseModule.resolve(120)
end

local function getFavoriteForAsset(p1)
	-- upvalues: PromiseModule (copy), Config (copy)
	if p1 == "GetFavoriteModel" then
		return PromiseModule.resolve(Config)
	else
		return PromiseModule.resolve("null")
	end
end

local function getFavoriteForBundle(p1)
	-- upvalues: PromiseModule (copy), Config (copy)
	if p1 == "GetFavoriteModel" then
		return PromiseModule.resolve(Config)
	else
		return PromiseModule.resolve("null")
	end
end

local function getEconomyProductInfo(_)
	-- upvalues: PromiseModule (copy), Config2 (copy)
	return PromiseModule.resolve(Config2)
end

local function getModelFromUserId(_)
	-- upvalues: PromiseModule (copy)
	return PromiseModule.resolve()
end

local function networkFailure(_, _)
	-- upvalues: PromiseModule (copy)
	return PromiseModule.reject("Failed to access network service")
end

local Module = {}
Module.__index = Module

function Module.new(p1, p2)
	-- upvalues: networkFailure (copy), getProductInfo (copy), getRobloxProductInfo (copy), getPlayerName (copy), getAssetBundles (copy), createFavoriteForAsset (copy), createFavoriteForBundle (copy), deleteFavoriteForAsset (copy), deleteFavoriteForBundle (copy), getAssetFavoriteCount (copy), getBundleFavoriteCount (copy), getFavoriteForAsset (copy), getFavoriteForBundle (copy), getEconomyProductInfo (copy), getModelFromUserId (copy), getVersionInfo (copy), getExperiencePlayability (copy), getExperienceInfo (copy), getItemDetails (copy), getBatchItemDetails (copy)
	local Data = if p1 then {
		getProductInfo = networkFailure,
		getPlayerName = networkFailure,
		getAssetBundles = networkFailure,
		createFavoriteForAsset = networkFailure,
		createFavoriteForBundle = networkFailure,
		deleteFavoriteForAsset = networkFailure,
		deleteFavoriteForBundle = networkFailure,
		getAssetFavoriteCount = networkFailure,
		getBundleFavoriteCount = networkFailure,
		getFavoriteForAsset = networkFailure,
		getFavoriteForBundle = networkFailure,
		getEconomyProductInfo = networkFailure,
		getModelFromUserId = networkFailure,
		getVersionInfo = networkFailure,
		getExperiencePlayability = networkFailure,
		getExperienceInfo = networkFailure,
		getItemDetails = networkFailure,
		getBatchItemDetails = networkFailure
	} else {
		getProductInfo = p2 and getProductInfo or getRobloxProductInfo,
		getPlayerName = getPlayerName,
		getAssetBundles = getAssetBundles,
		createFavoriteForAsset = createFavoriteForAsset,
		createFavoriteForBundle = createFavoriteForBundle,
		deleteFavoriteForAsset = deleteFavoriteForAsset,
		deleteFavoriteForBundle = deleteFavoriteForBundle,
		getAssetFavoriteCount = getAssetFavoriteCount,
		getBundleFavoriteCount = getBundleFavoriteCount,
		getFavoriteForAsset = getFavoriteForAsset,
		getFavoriteForBundle = getFavoriteForBundle,
		getEconomyProductInfo = getEconomyProductInfo,
		getModelFromUserId = getModelFromUserId,
		getVersionInfo = getVersionInfo,
		getExperiencePlayability = getExperiencePlayability,
		getExperienceInfo = getExperienceInfo,
		getItemDetails = getItemDetails,
		getBatchItemDetails = getBatchItemDetails
	}
	setmetatable(Data, {
		__tostring = function(): string
			return "MockService(Network)"
		end
	})
	
	return Data
end

function Module.GetMockAssetData()
	-- upvalues: Map (copy)
	return Map
end

function Module.GetMockHumanoidDescription()
	-- upvalues: HumanoidDescription (copy)
	return HumanoidDescription
end

function Module.GetMockHumanoidDescriptionEmpty()
	-- upvalues: HumanoidDescription2 (copy)
	return HumanoidDescription2
end

function Module.GetMockPlayerName(): string
	return "TEST"
end

function Module.GetMockAssetBundlesData()
	-- upvalues: Data (copy)
	return Data
end

function Module.GetMockFavoriteCount(): number
	return 120
end

function Module.GetFavoriteModelId(): string
	return "GetFavoriteModel"
end

function Module.GetProductInfo()
	-- upvalues: TestNameInfo (copy)
	return TestNameInfo
end

function Module.GetEconomyProductInfo()
	-- upvalues: Config2 (copy)
	return Config2
end

function Module.GetMockHumanoidDescriptionEmotes()
	-- upvalues: HumanoidDescription1 (copy)
	return HumanoidDescription1
end

function Module.GetVersionInfo()
	-- upvalues: Config3 (copy)
	return Config3
end

function Module.GetExperiencePlayability()
	-- upvalues: Data1 (copy)
	return { Data1 }
end

function Module.GetExperienceInfo()
	-- upvalues: FakenameInfo (copy)
	return { data = { FakenameInfo } }
end

return Module