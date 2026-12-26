-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.9ms ]]

local Parent = script.Parent
local Parent1 = Parent.Parent
local LuaSocialLibrariesDepsModule = require(Parent1.LuaSocialLibrariesDeps)
local LumberyakModule = require(Parent1.Lumberyak)
local HttpRequest = LuaSocialLibrariesDepsModule.httpRequest
local ShareLinksNetworkingModule = require(Parent1.ShareLinksNetworking)
local ShareLinksRoduxModule = require(Parent1.ShareLinksRodux)
local VirtualizedListModule = require(Parent1.VirtualizedList)
local UrlBuilderModule = require(Parent1.UrlBuilder)
local SocialLuaAnalyticsModule = require(Parent1.SocialLuaAnalytics)
local ContactImporterNetworking = LumberyakModule.Logger.new(nil, "ContactImporter"):new("ContactImporter Networking")
local ConfigResult = HttpRequest.config({
	requestFunction = function(p1, p2, p3)
		-- upvalues: ContactImporterNetworking (copy), HttpRequest (copy)
		ContactImporterNetworking:info("Fetching: {}", string.format("[ requestMethod = %q, url = %q ]", p2, p1))
		
		return HttpRequest.requestFunctions.HttpRbxApi(p1, p2, p3)
	end,
	postRequestFunction = function(p1, p2)
		-- upvalues: ContactImporterNetworking (copy)
		ContactImporterNetworking:debug("Returned: {}", string.format("[ requestMethod = %q, url = %q, statusCode = %s, body = %s ]", p2.requestMethod, p2.url, p1.StatusCode, p1.Body))
	end,
	maxRetryCount = game:DefineFastInt("ContactImporterHttpRetryCount", 3)
})
local RoduxKey = require(Parent.Common.Constants).RODUX_KEY
local ConfigResult1 = LuaSocialLibrariesDepsModule.RoduxNetworking.config({
	keyPath = RoduxKey .. ".NetworkStatus",
	networkImpl = ConfigResult
})
local ConfigResult2 = require(Parent1.ContactsRodux).config({ keyPath = RoduxKey .. ".Contacts" })
local RoactAppExperimentModule = require(Parent1.RoactAppExperiment)
local UIBloxModule = require(Parent1.UIBlox)

return {
	SocialLuaAnalytics = SocialLuaAnalyticsModule,
	Dash = require(Parent1.Dash),
	UIBlox = UIBloxModule,
	Roact = require(Parent1.Roact),
	RoactNavigation = require(Parent1.RoactNavigation),
	Rodux = require(Parent1.Rodux),
	ReactRoblox = require(Parent1.ReactRoblox),
	RoactRodux = require(Parent1.RoactRodux),
	LocalizationProvider = require(Parent1.Localization).LocalizationProvider,
	withLocalization = require(Parent1.Localization).withLocalization,
	Url = require(Parent1.Http).Url,
	t = require(Parent1.t),
	Promise = require(Parent1.Promise),
	llama = LuaSocialLibrariesDepsModule.llama,
	memoize = require(Parent1.AppCommonLib).memoize,
	RoduxNetworking = ConfigResult1,
	enumerate = require(Parent1.enumerate),
	IXPService = game:GetService("IXPService"),
	ShareLinksNetworking = ShareLinksNetworkingModule.config({ roduxNetworking = ConfigResult1 }),
	SocialLibraries = LuaSocialLibrariesDepsModule.SocialLibraries.config({}),
	SocialModalsCommon = require(Parent1.SocialModalsCommon),
	NetworkingContacts = require(Parent1.ContactsNetworking).config({ roduxNetworking = ConfigResult1 }),
	NetworkingFriends = require(Parent1.FriendsNetworking).config({ roduxNetworking = ConfigResult1 }),
	NetworkingUserSettings = LuaSocialLibrariesDepsModule.NetworkingUserSettings.config({ roduxNetworking = ConfigResult1 }),
	NetworkingAccountInformation = LuaSocialLibrariesDepsModule.NetworkingAccountInformation.config({ roduxNetworking = ConfigResult1 }),
	NetworkingAccountSettings = LuaSocialLibrariesDepsModule.NetworkingAccountSettings.config({ roduxNetworking = ConfigResult1 }),
	UrlBuilder = UrlBuilderModule.UrlBuilder,
	ContactsProtocol = require(Parent1.ContactsProtocol).ContactsProtocol,
	SMSProtocol = require(Parent1.SMSProtocol).SMSProtocol,
	PermissionsProtocol = require(Parent1.PermissionsProtocol).PermissionsProtocol,
	RoduxContacts = ConfigResult2,
	RoduxUserPermissions = LuaSocialLibrariesDepsModule.RoduxUserPermissions.config({ keyPath = RoduxKey .. ".UserPermissions" }),
	ShareLinksRodux = ShareLinksRoduxModule.config({ keyPath = RoduxKey .. ".ShareLinks" }),
	AppStorageService = game:GetService("AppStorageService"),
	UserInputService = game:GetService("UserInputService"),
	ThrottleUserId = require(Parent1.AppCommonLib).ThrottleUserId,
	getFStringSocialFriendsLayer = require(Parent1.SharedFlags).getFStringSocialFriendsLayer,
	FFlagFontFaceSocialFriends = require(Parent1.SharedFlags).FFlagFontFaceSocialFriends,
	Players = game:GetService("Players"),
	React = require(Parent1.React),
	FlatList = VirtualizedListModule.FlatList,
	SectionList = VirtualizedListModule.SectionList,
	useSelector = require(Parent1.RoactUtils).Hooks.RoactRodux.useSelector,
	useDispatch = require(Parent1.RoactUtils).Hooks.RoactRodux.useDispatch,
	usePrevious = require(Parent1.RoactUtils).Hooks.usePrevious,
	useNavigation = require(Parent1.Navigation).useNavigation,
	useLocalization = require(Parent1.Localization).Hooks.useLocalization,
	useStyle = UIBloxModule.Core.Style.useStyle,
	useUserExperiment = RoactAppExperimentModule.useUserExperiment,
	useEffectOnce = require(Parent1.RoactUtils).Hooks.useEffectOnce,
	DiscoverabilityOverlay = require(Parent1.DiscoverabilityModal).DiscoverabilityOverlay,
	DiscoverabilityAnalytics = require(Parent1.DiscoverabilityModal).Analytics,
	RoactExperimentProvider = RoactAppExperimentModule.Provider,
	UniversalAppPolicy = require(Parent1.UniversalAppPolicy).UniversalAppPolicy,
	AmpUpsell = require(Parent1.AmpUpsell),
	Foundation = require(Parent1.Foundation)
}