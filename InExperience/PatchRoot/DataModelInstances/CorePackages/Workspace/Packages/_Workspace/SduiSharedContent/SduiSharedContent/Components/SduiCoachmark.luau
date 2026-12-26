-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 4.4ms ]]

local SduiSharedContent = script:FindFirstAncestor("SduiSharedContent")
local Parent = SduiSharedContent.Parent
local ReactModule = require(Parent.React)
local FoundationModule = require(Parent.Foundation)
local NavigationModule = require(Parent.Navigation)
local DrawerModule = require(Parent.Drawer)
local RoactUtilsModule = require(Parent.RoactUtils)
local SignalsReactModule = require(Parent.SignalsReact)
local StreamNotificationsModule = require(Parent.StreamNotifications)
local SendCoachmarkImpressionModule = require(SduiSharedContent.Analytics.sendCoachmarkImpression)
local FFlagPromptsCoachmarkImpressionOnShow = require(Parent.SharedFlags).FFlagPromptsCoachmarkImpressionOnShow
local LuaAppUseNavFocusInSduiCoachmark = game:DefineFastFlag("LuaAppUseNavFocusInSduiCoachmark", false)
local LuaAppCoachmarkImpression = game:DefineFastFlag("LuaAppCoachmarkImpression", false)
local LuaAppHideSduiCoachmarkWhenFlyoutOpen = game:DefineFastFlag("LuaAppHideSduiCoachmarkWhenFlyoutOpen", false)
local LuaAppHideSduiCoachmarkWhenCentralOverlayOpen = game:DefineFastFlag("LuaAppHideSduiCoachmarkWhenCentralOverlayOpen", false)
local LuaAppHideSduiCoachmarkWhenNotificationStreamOpen = game:DefineFastFlag("LuaAppHideSduiCoachmarkWhenNotificationStreamOpen", false)
local FFlagEnableOnScreenAPIIntegration = require(Parent.SharedFlags).FFlagEnableOnScreenAPIIntegration
local UseIsRouteOnScreenFunction = require(Parent.RobloxAppNavigation).useIsRouteOnScreen
local Coachmark = FoundationModule.Coachmark
local UseNavigationFocusFunction = NavigationModule.useNavigationFocus
local UseDrawerVisibleFunction = DrawerModule.Hooks.useDrawerVisible
local UseSelectorFunction = RoactUtilsModule.Hooks.RoactRodux.useSelector
local UseSignalStateFunction = SignalsReactModule.useSignalState
local StreamNotificationStore = StreamNotificationsModule.StreamNotificationStore
local CollectionService = game:GetService("CollectionService")

return ReactModule.memo(function(p1)
	-- upvalues: ReactModule (copy), LuaAppUseNavFocusInSduiCoachmark (copy), FFlagEnableOnScreenAPIIntegration (copy), UseIsRouteOnScreenFunction (copy), UseNavigationFocusFunction (copy), LuaAppHideSduiCoachmarkWhenFlyoutOpen (copy), UseDrawerVisibleFunction (copy), LuaAppHideSduiCoachmarkWhenCentralOverlayOpen (copy), UseSelectorFunction (copy), LuaAppHideSduiCoachmarkWhenNotificationStreamOpen (copy), UseSignalStateFunction (copy), StreamNotificationStore (copy), CollectionService (copy), LuaAppCoachmarkImpression (copy), FFlagPromptsCoachmarkImpressionOnShow (copy), SendCoachmarkImpressionModule (copy), Coachmark (copy)
	local UseRefResult = ReactModule.useRef(nil)
	local UseStateResult, UseStateResult2 = ReactModule.useState(false)
	local UseStateResult1, UseStateResult2_1 = ReactModule.useState(false)
	local UseIsRouteOnScreenResult = if LuaAppUseNavFocusInSduiCoachmark and FFlagEnableOnScreenAPIIntegration then UseIsRouteOnScreenFunction() elseif LuaAppUseNavFocusInSduiCoachmark then UseNavigationFocusFunction() else nil
	local UseDrawerVisibleResult = if LuaAppHideSduiCoachmarkWhenFlyoutOpen then UseDrawerVisibleFunction() else false
	local UseSelectorResult = if LuaAppHideSduiCoachmarkWhenCentralOverlayOpen then UseSelectorFunction(function(p2): boolean
		return p2.CentralOverlay.OverlayType ~= nil
	end) else nil
	local UseSignalStateResult = if LuaAppHideSduiCoachmarkWhenNotificationStreamOpen then UseSignalStateFunction(StreamNotificationStore.getStreamPresented) else nil
	ReactModule.useEffect(function()
		-- upvalues: UseRefResult (copy), UseStateResult2_1 (copy), CollectionService (upval), p1 (copy)
		local function onTagAdded(Tagged)
			-- upvalues: UseRefResult (upval), UseStateResult2_1 (upval)
			if Tagged:IsA("GuiObject") then
				UseRefResult.current = Tagged
				UseStateResult2_1(true)
			end
		end
		
		local function onTagRemoved(_)
			-- upvalues: UseRefResult (upval), UseStateResult2_1 (upval)
			UseRefResult.current = nil
			UseStateResult2_1(false)
		end
		
		for _, Gui in CollectionService:GetTagged(p1.collectionServiceAnchorTag) do
			if Gui:IsA("GuiObject") then
				if not Gui:IsA("GuiObject") then break end
				UseRefResult.current = Gui
				UseStateResult2_1(true)
				break
			end
		end
		local Connection = CollectionService:GetInstanceAddedSignal(p1.collectionServiceAnchorTag):Connect(onTagAdded)
		local Connection1 = CollectionService:GetInstanceRemovedSignal(p1.collectionServiceAnchorTag):Connect(onTagRemoved)
		
		return function()
			-- upvalues: Connection (copy), Connection1 (copy)
			Connection:Disconnect()
			Connection1:Disconnect()
		end
	end, { p1.collectionServiceAnchorTag })
	local UseResult = ReactModule.useCallback(function()
		-- upvalues: UseStateResult2 (copy), p1 (copy)
		UseStateResult2(true)
		
		if p1.onClose then
			p1.onClose()
		end
	end, { p1.onClose })
	
	if LuaAppCoachmarkImpression or FFlagPromptsCoachmarkImpressionOnShow then
		local UseRefResult1 = ReactModule.useRef(false)
		local Inverted: boolean = UseStateResult1 and (not UseStateResult and (not (LuaAppUseNavFocusInSduiCoachmark and not UseIsRouteOnScreenResult) and (not (LuaAppHideSduiCoachmarkWhenFlyoutOpen and UseDrawerVisibleResult) and (not (LuaAppHideSduiCoachmarkWhenCentralOverlayOpen and UseSelectorResult) and not (LuaAppHideSduiCoachmarkWhenNotificationStreamOpen and UseSignalStateResult)))))
		ReactModule.useEffect(function()
			-- upvalues: Inverted (copy), UseRefResult1 (copy), FFlagPromptsCoachmarkImpressionOnShow (upval), p1 (copy), LuaAppCoachmarkImpression (upval), SendCoachmarkImpressionModule (upval)
			if not Inverted or UseRefResult1.current then return end
			if FFlagPromptsCoachmarkImpressionOnShow and p1.onShown then
				p1.onShown()
			end
			if LuaAppCoachmarkImpression then
				local Media = p1.media
				SendCoachmarkImpressionModule(p1.collectionServiceAnchorTag, (typeof(Media) ~= "table" or next(Media) ~= nil) and Media ~= nil)
			end
			UseRefResult1.current = true
		end, {
			Inverted,
			p1.collectionServiceAnchorTag,
			p1.media,
			if FFlagPromptsCoachmarkImpressionOnShow then p1.onShown else nil
		})
		
		if not Inverted then
			return nil
		end
	elseif not UseStateResult1 or UseStateResult or LuaAppUseNavFocusInSduiCoachmark and not UseIsRouteOnScreenResult or LuaAppHideSduiCoachmarkWhenFlyoutOpen and UseDrawerVisibleResult or LuaAppHideSduiCoachmarkWhenCentralOverlayOpen and UseSelectorResult or LuaAppHideSduiCoachmarkWhenNotificationStreamOpen and UseSignalStateResult then
		return nil
	end
	return ReactModule.createElement(Coachmark, {
		title = p1.title,
		text = p1.body,
		isOpen = if LuaAppUseNavFocusInSduiCoachmark then true else UseStateResult1 and not UseStateResult,
		side = p1.side,
		align = p1.align,
		anchorRef = UseRefResult,
		onClose = UseResult,
		actions = p1.actions,
		media = p1.media,
		testId = p1.testId
	})
end)