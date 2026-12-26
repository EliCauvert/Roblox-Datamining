-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.2ms ]]

local Parent = script:FindFirstAncestor("GameCollections").Parent
local UseNavigationFunction = require(Parent.Navigation).useNavigation
local ReactModule = require(Parent.React)
local UrlBuilder = require(Parent.UrlBuilder).UrlBuilder
local AppPage = require(Parent.RobloxAppEnums).AppPage
local UseAppPolicyFunction = require(Parent.UniversalAppPolicy).useAppPolicy
local UseRoactServiceFunction = require(Parent.RobloxAppHooks).useRoactService
local AppEventIngestService = require(Parent.RoactServiceTags).AppEventIngestService
local TModule = require(Parent.t)
local MutedErrorFunction = require(Parent.Loggers).mutedError
local LinkingProtocolModule = require(Parent.LinkingProtocol)
local DeepLinkSource = LinkingProtocolModule.Enums.DeepLinkSource
local Default = LinkingProtocolModule.LinkingProtocol.default
local StrictInterfaceResult = TModule.strictInterface({
	action = TModule.string,
	linkPath = TModule.string,
	webViewSupported = TModule.boolean,
	gameSetTypeId = TModule.optional(TModule.string),
	durationInSeconds = TModule.optional(TModule.number)
})

local function validateEventSchema(p1) --[[ Line: 30 | Recovered 4 calls inlined by the compiler ]]
	-- upvalues: StrictInterfaceResult (copy), MutedErrorFunction (copy)
	local StrictInterfaceResultResult, StrictInterfaceResultResult2 = StrictInterfaceResult(p1)
	
	if not StrictInterfaceResultResult then
		MutedErrorFunction(StrictInterfaceResultResult2)
	end
end

return function()
	-- upvalues: UseNavigationFunction (copy), UseAppPolicyFunction (copy), UseRoactServiceFunction (copy), AppEventIngestService (copy), ReactModule (copy), StrictInterfaceResult (copy), MutedErrorFunction (copy), UrlBuilder (copy), Default (copy), DeepLinkSource (copy), AppPage (copy), validateEventSchema (copy)
	local UseNavigationResult = UseNavigationFunction()
	local UseAppPolicyResult = UseAppPolicyFunction(function(p1)
		return p1.getWebViewSupport()
	end)
	local UseRoactServiceResult = UseRoactServiceFunction(AppEventIngestService)
	
	return ReactModule.useCallback(function(Text: string, p1, Title, GameSetTypeId, Callback)
		-- upvalues: UseAppPolicyResult (copy), StrictInterfaceResult (upval), MutedErrorFunction (upval), UseRoactServiceResult (copy), UrlBuilder (upval), Default (upval), DeepLinkSource (upval), UseNavigationResult (copy), AppPage (upval), validateEventSchema (upval)
		local function _(Action, DurationInSeconds)
			-- upvalues: Text (copy), GameSetTypeId (copy), UseAppPolicyResult (upval), StrictInterfaceResult (upval), MutedErrorFunction (upval), UseRoactServiceResult (upval), p1 (copy), validateEventSchema (upval)
			local Data = {
				linkPath = Text,
				action = Action,
				gameSetTypeId = GameSetTypeId,
				webViewSupported = UseAppPolicyResult,
				durationInSeconds = DurationInSeconds
			}
			validateEventSchema(Data)
			UseRoactServiceResult:sendEventDeferred(p1, "navigateToSortLink", Data)
		end
		
		local Data = {
			action = "click",
			durationInSeconds = nil,
			linkPath = Text,
			gameSetTypeId = GameSetTypeId,
			webViewSupported = UseAppPolicyResult
		}
		validateEventSchema(Data)
		UseRoactServiceResult:sendEventDeferred(p1, "navigateToSortLink", Data)
		
		if not UseAppPolicyResult then
			warn("WebView is not supported on this platform")
			
			return
		end
		local Detail = UrlBuilder.fromString(if string.find(Text, "/") == 1 then Text:gsub("/", "www:", 1) else Text)()
		local ClockTime = os.clock()
		local Data1 = {
			action = "open",
			durationInSeconds = nil,
			linkPath = Text,
			gameSetTypeId = GameSetTypeId,
			webViewSupported = UseAppPolicyResult
		}
		validateEventSchema(Data1)
		UseRoactServiceResult:sendEventDeferred(p1, "navigateToSortLink", Data1)
		Default:isURLRegistered(Detail):andThen(function(Result)
			-- upvalues: Default (upval), Detail (copy), DeepLinkSource (upval), UseNavigationResult (upval), AppPage (upval), Title (copy), ClockTime (copy), Text (copy), GameSetTypeId (copy), UseAppPolicyResult (upval), StrictInterfaceResult (upval), MutedErrorFunction (upval), UseRoactServiceResult (upval), p1 (copy), Callback (copy), validateEventSchema (upval)
			if not Result then
				UseNavigationResult.navigate(AppPage.GenericWebPage, {
					detail = Detail,
					extraProps = {
						title = Title,
						onClose = function()
							-- upvalues: ClockTime (upval), Text (upval), GameSetTypeId (upval), UseAppPolicyResult (upval), StrictInterfaceResult (upval), MutedErrorFunction (upval), UseRoactServiceResult (upval), p1 (upval), Callback (upval), validateEventSchema (upval)
							local Data = {
								action = "close",
								linkPath = Text,
								gameSetTypeId = GameSetTypeId,
								webViewSupported = UseAppPolicyResult,
								durationInSeconds = os.clock() - ClockTime
							}
							validateEventSchema(Data)
							UseRoactServiceResult:sendEventDeferred(p1, "navigateToSortLink", Data)
							
							if Callback then
								Callback()
							end
						end
					}
				})
				
				return
			end
			if Default:isInternalDlicEnabled() then
				Default:detectDeeplinkIntent((Default:createInternalDlic(Detail, DeepLinkSource.LuaInternal)))
			else
				Default:detectURL(Detail)
			end
		end)
	end, { UseNavigationResult, UseAppPolicyResult })
end