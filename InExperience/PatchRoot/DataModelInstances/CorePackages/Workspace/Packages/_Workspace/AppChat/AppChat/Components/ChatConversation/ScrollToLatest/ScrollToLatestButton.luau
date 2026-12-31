local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local FoundationModule = require(Parent.Foundation)
local ReactModule = require(Parent.React)
local ReactOtterModule = require(Parent.ReactOtter)
local UseLocalizationFunction = require(Parent.Localization).Hooks.useLocalization
local EventNamesModule = require(AppChat.Analytics.EventNames)
local UseAnalyticsModule = require(AppChat.Analytics.useAnalytics)
local FFlagAppChatScrollToLatestMotionModule = require(AppChat.Flags.FFlagAppChatScrollToLatestMotion)
local ButtonVariant = FoundationModule.Enums.ButtonVariant
local IconName = FoundationModule.Enums.IconName
local InputSize = FoundationModule.Enums.InputSize
local PopoverAlign = FoundationModule.Enums.PopoverAlign
local PopoverSide = FoundationModule.Enums.PopoverSide
local config = { duration = 0.15, easingStyle = { 0.2, 0, 0, 1 } }

local function useButtonMotion(Interactable, Callback, Callback1)
	-- upvalues: FoundationModule (copy), ReactModule (copy), ReactOtterModule (copy), config (copy)
	local ReducedMotion = FoundationModule.Hooks.usePreferences().reducedMotion
	local UseTokensResult = FoundationModule.Hooks.useTokens()
	local CallbackResult = Callback(UseTokensResult)
	local Size500 = UseTokensResult.Size.Size_500
	local UseAnimatedBindingResult, UseAnimatedBindingResult2 = ReactOtterModule.useAnimatedBinding(0, (ReactModule.useCallback(function(p1)
		-- upvalues: Callback1 (copy)
		if p1 == 0 then
			Callback1(false)
		end
	end, { Callback1 })))
	ReactModule.useEffect(function()
		-- upvalues: Interactable (copy), ReducedMotion (copy), Callback1 (copy), UseAnimatedBindingResult2 (copy), ReactOtterModule (upval), config (upval)
		local v1: number = if Interactable then 1 else 0
		
		if ReducedMotion then
			Callback1(false)
			UseAnimatedBindingResult2(ReactOtterModule.instant(v1))
			
			return
		else
			Callback1(true)
			UseAnimatedBindingResult2(ReactOtterModule.ease(v1, config))
		end
	end, { Interactable, ReducedMotion, Callback1 })
	
	return {
		isRendered = Interactable or not ReducedMotion,
		ref = ReactModule.useCallback(function(p1)
			-- upvalues: Interactable (copy)
			if p1 ~= nil then
				p1.Interactable = Interactable
			end
		end, { Interactable }),
		transparency = if ReducedMotion then nil else UseAnimatedBindingResult:map(function(p1: number): number
			return 1 - p1
		end),
		position = UseAnimatedBindingResult:map(function(p1: number): UDim2
			-- upvalues: ReducedMotion (copy), CallbackResult (copy), Size500 (copy)
			return UDim2.new(1, -CallbackResult, 1, (if ReducedMotion then 0 else math.round((1 - p1) * 8)) - Size500)
		end)
	}
end

local function ScrollToLatestButton(p1)
	-- upvalues: UseAnalyticsModule (copy), UseLocalizationFunction (copy), FFlagAppChatScrollToLatestMotionModule (copy), useButtonMotion (copy), ReactModule (copy), EventNamesModule (copy), FoundationModule (copy), PopoverSide (copy), PopoverAlign (copy), IconName (copy), InputSize (copy), ButtonVariant (copy)
	local UseAnalyticsModuleResult = UseAnalyticsModule()
	local UseLocalizationResult = UseLocalizationFunction({
		jumpToLatestMessages = "Feature.Chat.Action.JumpToLatestMessages"
	})
	local ConversationId = p1.conversationId
	local OnActivatedFunction = p1.onActivated
	local NoFFlagAppChatScrollToLatestMotionModule: boolean = not FFlagAppChatScrollToLatestMotionModule or p1.isVisible ~= false
	local v1 = nil
	
	if FFlagAppChatScrollToLatestMotionModule then
		assert(p1.setKeepMounted and p1.getRightInset, "Animated jump button needs mount and layout props")
		v1 = useButtonMotion(NoFFlagAppChatScrollToLatestMotionModule, p1.getRightInset, p1.setKeepMounted)
	end
	local UseResult = ReactModule.useCallback(function()
		-- upvalues: NoFFlagAppChatScrollToLatestMotionModule (copy), UseAnalyticsModuleResult (copy), EventNamesModule (upval), ConversationId (copy), OnActivatedFunction (copy)
		if NoFFlagAppChatScrollToLatestMotionModule then
			UseAnalyticsModuleResult.fireAnalyticsEvent(EventNamesModule.ConversationScrollToLatestBtnClicked, {
				messageListVersion = "viewRecycler",
				conversationId = ConversationId
			})
			OnActivatedFunction()
			
			return
		end
	end, {
		NoFFlagAppChatScrollToLatestMotionModule,
		UseAnalyticsModuleResult,
		ConversationId,
		OnActivatedFunction
	})
	
	return if v1 and not v1.isRendered then nil else ReactModule.createElement(FoundationModule.View, {
		ZIndex = 2,
		testId = "chat-conversation-scrollToLatest",
		tag = {
			["anchor-bottom-center auto-xy"] = FFlagAppChatScrollToLatestMotionModule,
			["position-bottom-right anchor-bottom-right auto-xy padding-medium"] = not FFlagAppChatScrollToLatestMotionModule
		},
		Position = if v1 then v1.position else nil,
		GroupTransparency = if v1 then v1.transparency else nil,
		ref = if v1 then v1.ref else nil
	}, {
		Tooltip = ReactModule.createElement(FoundationModule.Tooltip, {
			title = UseLocalizationResult.jumpToLatestMessages,
			side = PopoverSide.Left,
			align = PopoverAlign.Center
		}, {
			Button = ReactModule.createElement(FoundationModule.IconButton, {
				isCircular = true,
				testId = "chat-conversation-scrollToLatest-button",
				icon = if v1 then IconName.ChevronSmallDown else IconName.ChevronLargeDown,
				size = if v1 then InputSize.Small else InputSize.Medium,
				variant = if v1 then ButtonVariant.OverMedia else ButtonVariant.Standard,
				Selectable = if v1 then NoFFlagAppChatScrollToLatestMotionModule else nil,
				onActivated = UseResult
			})
		})
	})
end

local function ScrollToLatestButtonWithMotion(Tbl)
	-- upvalues: ReactModule (copy), ScrollToLatestButton (copy)
	local UseStateResult, UseStateResult2 = ReactModule.useState(false)
	
	if Tbl.isVisible == false and not UseStateResult then
		return nil
	else
		local Copy = table.clone(Tbl)
		Copy.setKeepMounted = UseStateResult2
		
		return ReactModule.createElement(ScrollToLatestButton, Copy)
	end
end

return if FFlagAppChatScrollToLatestMotionModule then ScrollToLatestButtonWithMotion else ScrollToLatestButton