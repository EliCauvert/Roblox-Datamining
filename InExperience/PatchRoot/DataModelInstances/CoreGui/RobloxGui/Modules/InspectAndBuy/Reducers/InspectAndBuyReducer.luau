-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.9ms ]]

local CorePackages = game:GetService("CorePackages")
local FetchingStatus = require(CorePackages.Workspace.Packages.Http).Reducers.FetchingStatus
local Parent = script.Parent
local RoduxModule = require(CorePackages.Packages.Rodux)
local ViewModule = require(Parent.View)
local PlayerIdModule = require(Parent.PlayerId)
local PlayerNameModule = require(Parent.PlayerName)
local AssetsModule = require(Parent.Assets)
local AssetBundlesModule = require(Parent.AssetBundles)
local BundlesModule = require(Parent.Bundles)
local EquippedAssetsModule = require(Parent.EquippedAssets)
local DetailsInformationModule = require(Parent.DetailsInformation)
local TryingOnInfoModule = require(Parent.TryingOnInfo)
local FavoritesModule = require(Parent.Favorites)
local LocaleModule = require(Parent.Locale)
local VisibleModule = require(Parent.Visible)
local ItemBeingPurchasedModule = require(Parent.ItemBeingPurchased)
local IsLoadedModule = require(Parent.IsLoaded)
local IsSubjectToChinaPoliciesModule = require(Parent.IsSubjectToChinaPolicies)
local GamepadEnabledModule = require(Parent.GamepadEnabled)
local StoreIdModule = require(Parent.StoreId)
local CollectibleResellableInstancesModule = require(Parent.CollectibleResellableInstances)
local CreatingExperiencesModule = require(Parent.CreatingExperiences)
local OverlayModule = require(Parent.Overlay)
local AvatarPreviewDetailsModule = require(Parent.AvatarPreviewDetails)

return RoduxModule.combineReducers({
	view = ViewModule,
	playerId = PlayerIdModule,
	playerName = PlayerNameModule,
	assets = AssetsModule,
	avatarPreviewDetails = if require(script.Parent.Parent.Flags.FFlagAXEnableFetchAvatarPreview) then AvatarPreviewDetailsModule else nil,
	bundles = BundlesModule,
	assetBundles = AssetBundlesModule,
	equippedAssets = EquippedAssetsModule,
	detailsInformation = DetailsInformationModule,
	tryingOnInfo = TryingOnInfoModule,
	favorites = FavoritesModule,
	locale = LocaleModule,
	visible = VisibleModule,
	itemBeingPurchased = ItemBeingPurchasedModule,
	gamepadEnabled = GamepadEnabledModule,
	isLoaded = IsLoadedModule,
	isSubjectToChinaPolicies = IsSubjectToChinaPoliciesModule,
	FetchingStatus = FetchingStatus,
	storeId = StoreIdModule,
	collectibleResellableInstances = CollectibleResellableInstancesModule,
	creatingExperiences = CreatingExperiencesModule,
	overlay = OverlayModule
})