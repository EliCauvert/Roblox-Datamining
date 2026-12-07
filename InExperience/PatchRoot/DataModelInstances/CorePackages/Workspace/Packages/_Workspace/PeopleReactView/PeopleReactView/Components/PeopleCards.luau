local PeopleReactView = script:FindFirstAncestor("PeopleReactView")
local Parent = PeopleReactView.Parent
local ReactModule = require(Parent.React)
local SignalsReactModule = require(Parent.SignalsReact)
local FoundationModule = require(Parent.Foundation)
local UseScaledValueFunction = FoundationModule.Hooks.useScaledValue
local UseTokensFunction = FoundationModule.Hooks.useTokens
local View = FoundationModule.View
local ResponsiveModule = require(Parent.Responsive)
local UsePreferredInputFunction = ResponsiveModule.usePreferredInput
local Input = ResponsiveModule.Input
local UseLastInputModeFunction = require(Parent.FocusNavigationUtils).useLastInputMode
local PeopleServiceModule = require(Parent.PeopleService)
local _ = require(PeopleReactView.Stores.GetScrollingFrameStore)
local UseCardWidthModule = require(PeopleReactView.Hooks.useCardWidth)
local UseCardLayoutValuesModule = require(PeopleReactView.Hooks.useCardLayoutValues)
local UseGetPeopleServiceModule = require(PeopleReactView.Hooks.useGetPeopleService)
local ResolveMinimumCardWidthModule = require(PeopleReactView.Utils.resolveMinimumCardWidth)
local PersonCardModule = require(PeopleReactView.Components.Card.PersonCard)
local LazyPersonCardModule = require(PeopleReactView.Components.Card.LazyPersonCard)
local VirtualizedGridModule = require(PeopleReactView.Components.Common.VirtualizedGrid)
local ConstantsModule = require(PeopleReactView.Constants)
local LocalPlayer = game:GetService("Players").LocalPlayer
local SharedFlagsModule = require(Parent.SharedFlags)
local FFlagSideSheetOpenPeoplePage = SharedFlagsModule.FFlagSideSheetOpenPeoplePage
local FFlagDeferPeoplePageContentsBesideSideSheet = SharedFlagsModule.FFlagDeferPeoplePageContentsBesideSideSheet
local FlagsService = PeopleServiceModule.getService("Flags")
local GetFFlagPeoplePageEnablePersonSignalStoreFunction = FlagsService.GetFFlagPeoplePageEnablePersonSignalStore
local GetFFlagPeoplePageLazyRenderCardsFunction = FlagsService.GetFFlagPeoplePageLazyRenderCards
local MaxNumUniversesExposedToCardTooltip = game:DefineFastInt("MaxNumUniversesExposedToCardTooltip", 3)
local Flag = false

return ReactModule.memo(function(Frame: Frame)
	-- upvalues: UseTokensFunction (copy), UseScaledValueFunction (copy), ConstantsModule (copy), FFlagDeferPeoplePageContentsBesideSideSheet (copy), FFlagSideSheetOpenPeoplePage (copy), ResolveMinimumCardWidthModule (copy), ReactModule (copy), GetFFlagPeoplePageEnablePersonSignalStoreFunction (copy), UseCardLayoutValuesModule (copy), UseCardWidthModule (copy), UseGetPeopleServiceModule (copy), SignalsReactModule (copy), GetFFlagPeoplePageLazyRenderCardsFunction (copy), UseLastInputModeFunction (copy), UsePreferredInputFunction (copy), Input (copy), Flag (ref), MaxNumUniversesExposedToCardTooltip (copy), LazyPersonCardModule (copy), PersonCardModule (copy), LocalPlayer (copy), VirtualizedGridModule (copy), View (copy)
	local UseTokensResult = UseTokensFunction()
	local Medium = UseTokensResult.Gap.Medium
	local UseScaledValueResult = UseScaledValueFunction(ConstantsModule.PEOPLEPAGE.PEOPLE_CARDS.MINIMUM_CARD_WIDTH)
	local ResolveMinimumCardWidthModuleResult = if FFlagDeferPeoplePageContentsBesideSideSheet and FFlagSideSheetOpenPeoplePage then ResolveMinimumCardWidthModule(Frame.minimumCardWidth, UseScaledValueResult, UseTokensResult.Config.UI.Scale) elseif FFlagSideSheetOpenPeoplePage and Frame.minimumCardWidth then Frame.minimumCardWidth * UseTokensResult.Config.UI.Scale else UseScaledValueResult
	local IsCompactCardLayout = nil
	local UseStateResult2 = nil
	local Callback3 = nil
	
	if FFlagSideSheetOpenPeoplePage then
		IsCompactCardLayout, UseStateResult2 = ReactModule.useState(false)
		Callback3 = ReactModule.useCallback(function(p1)
			-- upvalues: UseStateResult2 (ref), UseScaledValueResult (copy)
			UseStateResult2(p1 < UseScaledValueResult)
		end, { UseScaledValueResult })
	end
	local UseCardLayoutValuesModuleResult = nil
	local Callback2 = nil
	local ItemHeight = nil
	local NumColumns = nil
	local Callback = nil
	
	if GetFFlagPeoplePageEnablePersonSignalStoreFunction() then
		UseCardLayoutValuesModuleResult, Callback2 = UseCardWidthModule()
	else
		UseCardLayoutValuesModuleResult, ItemHeight, NumColumns, Callback = UseCardLayoutValuesModule()
	end
	local v1 = nil
	local Callback1 = nil
	
	if not GetFFlagPeoplePageEnablePersonSignalStoreFunction() then
		v1, Callback1 = ReactModule.useState(false)
	end
	local PeopleListStore = UseGetPeopleServiceModule("PeopleListStore")
	local UseSignalStateResult = if GetFFlagPeoplePageEnablePersonSignalStoreFunction() then nil else SignalsReactModule.useSignalState(PeopleListStore.people)
	
	if GetFFlagPeoplePageEnablePersonSignalStoreFunction() then
		SignalsReactModule.useSignalState(PeopleListStore.peopleSignalMap.getCount)
	end
	local UseLastInputModeResult = if GetFFlagPeoplePageLazyRenderCardsFunction() then UseLastInputModeFunction() else nil
	local UsePreferredInputResult = if GetFFlagPeoplePageLazyRenderCardsFunction() then UsePreferredInputFunction() else nil
	local UseMemoResult = if GetFFlagPeoplePageLazyRenderCardsFunction() then ReactModule.useMemo(function(): boolean
		-- upvalues: UseLastInputModeResult (copy), UsePreferredInputResult (copy), Input (upval)
		return UseLastInputModeResult == "Focus" or UsePreferredInputResult ~= Input.Pointer
	end, { UseLastInputModeResult, UsePreferredInputResult }) else nil
	local UseMemoResult1 = ReactModule.useMemo(function(): boolean
		-- upvalues: GetFFlagPeoplePageEnablePersonSignalStoreFunction (upval), v1 (ref), Flag (upval), Frame (copy), ConstantsModule (upval), MaxNumUniversesExposedToCardTooltip (upval)
		if not GetFFlagPeoplePageEnablePersonSignalStoreFunction() and v1 or (Flag or not Frame.getUniversesExposedTo or not Frame.addUniverseToExposureList) then
			return false
		end
		local Count = 0
		
		for _, value in Frame.getUniversesExposedTo(ConstantsModule.PEOPLEPAGE.CARD_TOOLTIP.UNIVERSES_EXPOSED_TO_CARD_TOOLTIP) do
			if value == game.GameId then
				return false
			end
			Count += 1
		end
		if MaxNumUniversesExposedToCardTooltip <= Count then
			return false
		else
			Frame.addUniverseToExposureList(ConstantsModule.PEOPLEPAGE.CARD_TOOLTIP.UNIVERSES_EXPOSED_TO_CARD_TOOLTIP, game.GameId)
			
			return true
		end
	end, if GetFFlagPeoplePageEnablePersonSignalStoreFunction() then {
		Frame.getUniversesExposedTo,
		Frame.addUniverseToExposureList
	} else {
		v1,
		Frame.getUniversesExposedTo,
		Frame.addUniverseToExposureList
	})
	local UseResult = ReactModule.useCallback(function()
		-- upvalues: Flag (upval), GetFFlagPeoplePageEnablePersonSignalStoreFunction (upval), Callback1 (ref)
		Flag = true
		
		if not GetFFlagPeoplePageEnablePersonSignalStoreFunction() then
			Callback1(true)
		end
	end, {})
	ReactModule.useEffect(function()
		-- upvalues: UseResult (copy)
		return function()
			-- upvalues: UseResult (upval)
			UseResult()
		end
	end, {})
	local UseResult1 = ReactModule.useCallback(function(Frame)
		-- upvalues: Callback2 (ref), ResolveMinimumCardWidthModuleResult (copy), Medium (copy), FFlagSideSheetOpenPeoplePage (upval), Callback3 (ref)
		local CallbackResult = Callback2(ResolveMinimumCardWidthModuleResult, Frame.AbsoluteSize.X, Medium)
		
		if FFlagSideSheetOpenPeoplePage then
			Callback3(CallbackResult)
		end
	end, if FFlagSideSheetOpenPeoplePage then {
		Callback2,
		Callback3,
		ResolveMinimumCardWidthModuleResult,
		Medium
	} else { Callback2, ResolveMinimumCardWidthModuleResult, Medium })
	local Elements = {}
	
	if GetFFlagPeoplePageEnablePersonSignalStoreFunction() then
		Elements = {}
		PeopleListStore.peopleSignalMap.iterateData(function(Text, p1)
			-- upvalues: Elements (ref), ReactModule (upval), GetFFlagPeoplePageLazyRenderCardsFunction (upval), LazyPersonCardModule (upval), PersonCardModule (upval), UseCardLayoutValuesModuleResult (ref), UseMemoResult1 (copy), LocalPlayer (upval), UseResult (copy), Frame (copy), UseMemoResult (copy), IsCompactCardLayout (ref)
			Elements["PersonCard_" .. Text] = ReactModule.createElement(if GetFFlagPeoplePageLazyRenderCardsFunction() then LazyPersonCardModule else PersonCardModule, {
				width = UseCardLayoutValuesModuleResult,
				person = p1.getPerson(),
				showTooltip = UseMemoResult1 and (LocalPlayer ~= nil and Text == LocalPlayer.UserId),
				onDismissTooltip = UseResult,
				layoutOrder = p1.getOrder,
				scrollingFrameStore = if GetFFlagPeoplePageLazyRenderCardsFunction() then Frame.scrollingFrameStore else nil,
				shouldShowMenu = if GetFFlagPeoplePageLazyRenderCardsFunction() then UseMemoResult else nil,
				isCompactCardLayout = IsCompactCardLayout
			})
		end, false)
	end
	return if GetFFlagPeoplePageEnablePersonSignalStoreFunction() then ReactModule.createElement(View, {
		tag = "size-full-0 auto-y",
		layout = {
			Wraps = true,
			FillDirection = Enum.FillDirection.Horizontal,
			SortOrder = Enum.SortOrder.LayoutOrder,
			Padding = UDim.new(0, Medium)
		},
		LayoutOrder = Frame.LayoutOrder,
		onAbsoluteSizeChanged = UseResult1
	}, Elements) else ReactModule.createElement(VirtualizedGridModule, {
		scrollingFrameStore = Frame.scrollingFrameStore,
		itemWidth = UseCardLayoutValuesModuleResult,
		itemHeight = ItemHeight,
		numColumns = NumColumns,
		gapSize = Medium,
		numItems = #UseSignalStateResult,
		layoutOrder = Frame.LayoutOrder,
		onContainerWidthChanged = ReactModule.useCallback(function(p1)
			-- upvalues: Callback (ref), ResolveMinimumCardWidthModuleResult (copy), Medium (copy), FFlagSideSheetOpenPeoplePage (upval), Callback3 (ref)
			local CallbackResult = Callback(ResolveMinimumCardWidthModuleResult, p1, Medium)
			
			if FFlagSideSheetOpenPeoplePage then
				Callback3(CallbackResult)
			end
		end, if FFlagSideSheetOpenPeoplePage then {
			Callback,
			Callback3,
			ResolveMinimumCardWidthModuleResult,
			Medium
		} else { ResolveMinimumCardWidthModuleResult, Medium }),
		getElement = ReactModule.useCallback(function(p1: number)
			-- upvalues: UseSignalStateResult (copy), ReactModule (upval), PersonCardModule (upval), UseCardLayoutValuesModuleResult (ref), UseMemoResult1 (copy), UseResult (copy), UseMemoResult (copy), IsCompactCardLayout (ref)
			local UseSignalStateResultEntry = if p1 > 0 and p1 <= #UseSignalStateResult then UseSignalStateResult[p1] else nil
			
			return if UseSignalStateResultEntry then ReactModule.createElement(PersonCardModule, {
				width = UseCardLayoutValuesModuleResult,
				person = UseSignalStateResultEntry,
				showTooltip = UseMemoResult1,
				onDismissTooltip = UseResult,
				shouldShowMenu = UseMemoResult,
				isCompactCardLayout = IsCompactCardLayout
			}) else nil
		end, {
			UseSignalStateResult,
			UseMemoResult1,
			UseMemoResult,
			UseResult,
			IsCompactCardLayout
		})
	})
end)