-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 6.4ms ]]

local VirtualEvents = script:FindFirstAncestor("VirtualEvents")
local Parent = VirtualEvents.Parent
local IXPService = game:GetService("IXPService")
local FireEventDetailsPageVisitModule = require(VirtualEvents.Analytics.fireEventDetailsPageVisit)
local FetchEventDetailsPageModule = require(script.Parent.fetchEventDetailsPage)
local GetEventDetailsPageKeyModule = require(script.Parent.getEventDetailsPageKey)
local EventDetailsFeedSkeletonModule = require(script.Parent.EventDetailsFeedSkeleton)
local EventDetailsFullBleedSkeletonModule = require(script.Parent.EventDetailsFullBleedSkeleton)
local EventDetailsActionBarSkeletonModule = require(script.Parent.EventDetailsActionBarSkeleton)
local _ = require(Parent.Navigation)
local FoundationModule = require(Parent.Foundation)
local UseTokensFunction = FoundationModule.Hooks.useTokens
local ReactModule = require(Parent.React)
local UseNavigationFunction = require(Parent.Navigation).useNavigation
local UseRouteNameFunction = require(Parent.Navigation).useRouteName
local UseNavigationFocusFunction = require(Parent.Navigation).useNavigationFocus
local UseDeviceTypeFunction = require(Parent.RobloxAppHooks).useDeviceType
local SduiSharedUtilitiesModule = require(Parent.SduiSharedUtilities)
local SduiPageEntryPoint = SduiSharedUtilitiesModule.SduiPageEntryPoint
local SduiFeatureEntryPoint = SduiSharedUtilitiesModule.SduiFeatureEntryPoint
local SduiLoadTimer = SduiSharedUtilitiesModule.SduiLoadTimer
local RobloxAppEnumsModule = require(Parent.RobloxAppEnums)
local AppPage = RobloxAppEnumsModule.AppPage
local DeviceType = RobloxAppEnumsModule.DeviceType
local FFlagLuaAppSduiEventDetailsLogExposure = require(Parent.SharedFlags).FFlagLuaAppSduiEventDetailsLogExposure
local FFlagLuaAppSduiEventDetailsCenterSheet = require(Parent.SharedFlags).FFlagLuaAppSduiEventDetailsCenterSheet
local FFlagLuaAppSduiEventDetailsActionBarInFeed = require(Parent.SharedFlags).FFlagLuaAppSduiEventDetailsActionBarInFeed
local FStringLuaAppSduiEventDetailsIxpLayer = require(Parent.SharedFlags).FStringLuaAppSduiEventDetailsIxpLayer
local FFlagSduiPageEntryUseSharedHooks = require(Parent.SharedFlags).FFlagSduiPageEntryUseSharedHooks
local FFlagLuaAppSduiEventDetailsSheetFocusNavigation = require(Parent.SharedFlags).FFlagLuaAppSduiEventDetailsSheetFocusNavigation

local function getFromPropsOrNavigationParams(p1, p2) --[[ Line: 49 | Recovered 2 calls inlined by the compiler ]]
	local ExtraPropsParam = p1.navigation and p1.navigation.getParam("extraProps")
	
	return p1[p2] or ExtraPropsParam and ExtraPropsParam[p2]
end

local function _(Text, Text1): string
	return Text .. "_" .. Text1
end

return ReactModule.memo(function(p1)
	-- upvalues: UseTokensFunction (copy), GetEventDetailsPageKeyModule (copy), ReactModule (copy), SduiLoadTimer (copy), AppPage (copy), UseNavigationFunction (copy), UseRouteNameFunction (copy), UseNavigationFocusFunction (copy), FFlagLuaAppSduiEventDetailsCenterSheet (copy), UseDeviceTypeFunction (copy), DeviceType (copy), FFlagLuaAppSduiEventDetailsSheetFocusNavigation (copy), Parent (copy), FetchEventDetailsPageModule (copy), FFlagLuaAppSduiEventDetailsLogExposure (copy), IXPService (copy), FStringLuaAppSduiEventDetailsIxpLayer (copy), FireEventDetailsPageVisitModule (copy), FoundationModule (copy), SduiFeatureEntryPoint (copy), EventDetailsFullBleedSkeletonModule (copy), SduiPageEntryPoint (copy), FFlagSduiPageEntryUseSharedHooks (copy), EventDetailsFeedSkeletonModule (copy), FFlagLuaAppSduiEventDetailsActionBarInFeed (copy), EventDetailsActionBarSkeletonModule (copy), getFromPropsOrNavigationParams (copy)
	local UseTokensResult = UseTokensFunction()
	local ExtraPropsParam = p1.navigation and p1.navigation.getParam("extraProps")
	local EventId = (if p1.eventId then p1.eventId else ExtraPropsParam and ExtraPropsParam.eventId) or p1.navigation and p1.navigation.getParam("detail")
	local UniverseId = getFromPropsOrNavigationParams(p1, "universeId")
	local ReferralSource = getFromPropsOrNavigationParams(p1, "referralSource")
	local EventDetailsPageKeyModule = GetEventDetailsPageKeyModule(EventId)
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: p1 (copy), SduiLoadTimer (upval), AppPage (upval)
		local ExtraPropsParam = p1.navigation and p1.navigation.getParam("extraProps")
		
		return (if p1.pageTimer then p1.pageTimer else ExtraPropsParam and ExtraPropsParam.pageTimer) or SduiLoadTimer.createLoadTimer(AppPage.EventDetails)
	end, {})
	local UseNavigationResult = UseNavigationFunction()
	local UseRouteNameResult = UseRouteNameFunction()
	local UseNavigationFocusResult = UseNavigationFocusFunction()
	local IsDesktopMatch: boolean? = nil
	
	if FFlagLuaAppSduiEventDetailsCenterSheet then
		local UseDeviceTypeResult = UseDeviceTypeFunction()
		IsDesktopMatch = UseDeviceTypeResult == DeviceType.Desktop or UseDeviceTypeResult == DeviceType.Tablet
	end
	local UseResult = ReactModule.useCallback(function()
		-- upvalues: UseRouteNameResult (copy), AppPage (upval), UseNavigationFocusResult (copy), UseNavigationResult (copy)
		if UseRouteNameResult == AppPage.EventDetails and UseNavigationFocusResult then
			UseNavigationResult.goBack()
		end
	end, {
		UseNavigationResult,
		UseRouteNameResult,
		UseNavigationFocusResult
	})
	local Enabled = false
	local UseResult1 = UseResult
	local v1 = nil
	local UseComposedRefResult = nil
	
	if FFlagLuaAppSduiEventDetailsSheetFocusNavigation then
		local UseStateResult2
		Enabled, UseStateResult2 = ReactModule.useState(false)
		local UseResult2 = ReactModule.useCallback(function()
			-- upvalues: UseStateResult2 (copy)
			UseStateResult2(true)
		end, {})
		v1 = UseResult2
		ReactModule.useEffect(function()
			-- upvalues: UseNavigationFocusResult (copy), UseStateResult2 (copy)
			if not UseNavigationFocusResult then
				UseStateResult2(false)
			end
		end, { UseNavigationFocusResult })
		UseResult1 = ReactModule.useCallback(function()
			-- upvalues: UseStateResult2 (copy), UseResult (copy)
			UseStateResult2(false)
			UseResult()
		end, { UseResult })
		local v2 = require(script.Parent.useEventDetailsSheetFocusNavigation)(UseResult2, UseNavigationFocusResult)
		local UseRefResult = ReactModule.useRef(nil)
		local UseResult3 = ReactModule.useCallback(function(Current)
			-- upvalues: UseRefResult (copy), UseStateResult2 (copy)
			if Current and UseRefResult.current and Current ~= UseRefResult.current then
				UseStateResult2(false)
			end
			if Current then
				UseRefResult.current = Current
			end
		end, {})
		UseComposedRefResult = require(Parent.ReactUtils).useComposedRef(v2, UseResult3)
	end
	ReactModule.useEffect(function()
		-- upvalues: EventId (copy), FetchEventDetailsPageModule (upval), UseMemoResult (copy)
		if EventId then
			FetchEventDetailsPageModule(EventId, UseMemoResult)
		end
	end, { EventId, UseMemoResult })
	ReactModule.useEffect(function()
		-- upvalues: EventId (copy), FFlagLuaAppSduiEventDetailsLogExposure (upval), IXPService (upval), FStringLuaAppSduiEventDetailsIxpLayer (upval)
		if EventId and FFlagLuaAppSduiEventDetailsLogExposure then
			IXPService:LogFlagLinkedUserLayerExposure(FStringLuaAppSduiEventDetailsIxpLayer)
		end
	end, { EventId })
	ReactModule.useEffect(function()
		-- upvalues: EventId (copy), FireEventDetailsPageVisitModule (upval), UniverseId (copy), ReferralSource (copy)
		if EventId then
			FireEventDetailsPageVisitModule({
				virtualEventId = EventId,
				universeId = tostring(UniverseId or ""),
				channel = ReferralSource or "link"
			})
		end
	end, { EventId })
	local UseRefResult1 = ReactModule.useRef(nil)
	
	if EventId == nil then
		return nil
	else
		return ReactModule.createElement(FoundationModule.Sheet.Root, {
			isOpen = if FFlagLuaAppSduiEventDetailsSheetFocusNavigation then UseNavigationFocusResult and not Enabled else UseNavigationFocusResult,
			snapPoints = { 1 },
			displaySize = FoundationModule.Enums.DialogSize.Large,
			preferCenterSheet = IsDesktopMatch,
			centerSheetHeight = if FFlagLuaAppSduiEventDetailsCenterSheet then 1 else nil,
			onClose = UseResult1,
			ref = UseComposedRefResult
		}, {
			FullBleed = ReactModule.createElement(FoundationModule.Sheet.FullBleed, { aspectRatio = 1.7777777777777777 }, {
				FullBleedContent = ReactModule.createElement(SduiFeatureEntryPoint, {
					identifier = "event_details_sheet_full_bleed",
					shouldDisplayError = false,
					appPage = AppPage.EventDetails,
					configKey = EventDetailsPageKeyModule,
					loadingSlot = ReactModule.createElement(EventDetailsFullBleedSkeletonModule),
					Size = UDim2.fromScale(1, 1),
					AutomaticSize = Enum.AutomaticSize.None
				})
			}),
			Content = ReactModule.createElement(FoundationModule.Sheet.Content, { scrollingFrameRef = UseRefResult1 }, ReactModule.createElement(SduiPageEntryPoint, {
				includeNavigationHeaderBar = false,
				disableRootPadding = true,
				snackbarPortalLayoutOrder = 2147483647,
				appPage = AppPage.EventDetails,
				configKey = EventDetailsPageKeyModule,
				identifier = if FFlagSduiPageEntryUseSharedHooks then "event_details_feed" else EventDetailsPageKeyModule .. "_" .. "event_details_feed",
				onCloseActivated = if FFlagLuaAppSduiEventDetailsSheetFocusNavigation then v1 else nil,
				pageTimer = UseMemoResult,
				backgroundStyle = UseTokensResult.Color.None,
				scrollingFrameRef = UseRefResult1,
				loadingSlot = ReactModule.createElement(EventDetailsFeedSkeletonModule)
			})),
			Actions = if FFlagLuaAppSduiEventDetailsActionBarInFeed then nil else ReactModule.createElement(FoundationModule.Sheet.Actions, nil, ReactModule.createElement(SduiFeatureEntryPoint, {
				identifier = "event_details_action_bar",
				shouldDisplayError = false,
				appPage = AppPage.EventDetails,
				configKey = EventDetailsPageKeyModule,
				loadingSlot = ReactModule.createElement(EventDetailsActionBarSkeletonModule)
			}))
		})
	end
end)