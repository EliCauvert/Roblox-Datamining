-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.7ms ]]

local Parent = script.Parent
local Parent1 = Parent.Parent
local LuaSocialLibrariesDepsModule = require(Parent1.LuaSocialLibrariesDeps)
local RoduxKey = require(Parent.Common.Constants).RODUX_KEY
local RoduxNetworking = LuaSocialLibrariesDepsModule.RoduxNetworking
local HttpRequest = LuaSocialLibrariesDepsModule.httpRequest
local NewResult = require(Parent1.Lumberyak).Logger.new(nil, RoduxKey):new(RoduxKey .. " Networking")
local ConfigResult = RoduxNetworking.config({
	keyPath = RoduxKey .. ".NetworkStatus",
	networkImpl = HttpRequest.config({
		requestFunction = function(p1, p2, p3)
			-- upvalues: NewResult (copy), HttpRequest (copy)
			NewResult:info("Fetching: {}", string.format("[ requestMethod = %q, url = %q ]", p2, p1))
			
			return HttpRequest.requestFunctions.HttpRbxApi(p1, p2, p3)
		end,
		postRequestFunction = function(p1, p2)
			-- upvalues: NewResult (copy)
			NewResult:debug("Returned: {}", string.format("[ requestMethod = %q, url = %q, statusCode = %s, body = %s ]", p2.requestMethod, p2.url, p1.StatusCode, p1.Body))
		end,
		maxRetryCount = game:DefineFastInt("SetAliasHttpRetryCount", 3)
	})
})

return {
	AppStorageService = game:GetService("AppStorageService"),
	Analytics = require(Parent1.Analytics),
	SocialLuaAnalytics = require(Parent1.SocialLuaAnalytics),
	Dash = require(Parent1.Dash),
	UIBlox = require(Parent1.UIBlox),
	Roact = require(Parent1.Roact),
	RoactRodux = require(Parent1.RoactRodux),
	RoactNavigation = require(Parent1.RoactNavigation),
	Rodux = require(Parent1.Rodux),
	React = require(Parent1.React),
	ContactsProtocol = require(Parent1.ContactsProtocol).ContactsProtocol,
	Promise = require(Parent1.Promise),
	enumerate = require(Parent1.enumerate),
	UserProfiles = require(Parent1.UserProfiles),
	RoactFitComponents = LuaSocialLibrariesDepsModule.RoactFitComponents,
	RoduxNetworking = ConfigResult,
	NetworkingAliases = LuaSocialLibrariesDepsModule.NetworkingAliases.config({ roduxNetworking = ConfigResult }),
	RoduxAliases = LuaSocialLibrariesDepsModule.RoduxAliases.config({ keyPath = RoduxKey .. ".Aliases" }),
	SocialLibraries = LuaSocialLibrariesDepsModule.SocialLibraries.config({}),
	LocalizationProvider = require(Parent1.Localization).LocalizationProvider,
	Hooks = {
		useEffectOnMount = require(Parent1.RoactUtils).Hooks.useEffectOnMount,
		useLocalization = require(Parent1.Localization).Hooks.useLocalization,
		useSelector = require(Parent1.RoactUtils).Hooks.RoactRodux.useSelector,
		useDispatch = require(Parent1.RoactUtils).Hooks.RoactRodux.useDispatch,
		useLocalUserId = require(Parent1.RobloxAppHooks).useLocalUserId
	},
	Foundation = require(Parent1.Foundation)
}