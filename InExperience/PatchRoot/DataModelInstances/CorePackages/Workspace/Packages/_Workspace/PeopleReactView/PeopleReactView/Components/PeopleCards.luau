-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.3ms ]]

local PeopleReactView = script:FindFirstAncestor("PeopleReactView")
local Parent = PeopleReactView.Parent
local ReactModule = require(Parent.React)
local SignalsReactModule = require(Parent.SignalsReact)
local FoundationModule = require(Parent.Foundation)
local UseScaledValueFunction = FoundationModule.Hooks.useScaledValue
local UseTokensFunction = FoundationModule.Hooks.useTokens
local _ = require(PeopleReactView.Stores.GetScrollingFrameStore)
local UseCardLayoutValuesModule = require(PeopleReactView.Hooks.useCardLayoutValues)
local UseGetPeopleServiceModule = require(PeopleReactView.Hooks.useGetPeopleService)
local ResolveMinimumCardWidthModule = require(PeopleReactView.Utils.resolveMinimumCardWidth)
local PersonCardModule = require(PeopleReactView.Components.Card.PersonCard)
local VirtualizedGridModule = require(PeopleReactView.Components.Common.VirtualizedGrid)
local ConstantsModule = require(PeopleReactView.Constants)
local SharedFlagsModule = require(Parent.SharedFlags)
local FFlagSideSheetOpenPeoplePage = SharedFlagsModule.FFlagSideSheetOpenPeoplePage
local FFlagDeferPeoplePageContentsBesideSideSheet = SharedFlagsModule.FFlagDeferPeoplePageContentsBesideSideSheet
local MaxNumUniversesExposedToCardTooltip = game:DefineFastInt("MaxNumUniversesExposedToCardTooltip", 3)
local Flag = false

return ReactModule.memo(function(Frame)
	-- upvalues: UseTokensFunction (copy), UseScaledValueFunction (copy), ConstantsModule (copy), FFlagDeferPeoplePageContentsBesideSideSheet (copy), FFlagSideSheetOpenPeoplePage (copy), ResolveMinimumCardWidthModule (copy), ReactModule (copy), UseCardLayoutValuesModule (copy), UseGetPeopleServiceModule (copy), SignalsReactModule (copy), Flag (ref), MaxNumUniversesExposedToCardTooltip (copy), PersonCardModule (copy), VirtualizedGridModule (copy)
	local UseTokensResult = UseTokensFunction()
	local Medium = UseTokensResult.Gap.Medium
	local UseScaledValueResult = UseScaledValueFunction(ConstantsModule.PEOPLEPAGE.PEOPLE_CARDS.MINIMUM_CARD_WIDTH)
	local ResolveMinimumCardWidthModuleResult = if FFlagDeferPeoplePageContentsBesideSideSheet and FFlagSideSheetOpenPeoplePage then ResolveMinimumCardWidthModule(Frame.minimumCardWidth, UseScaledValueResult, UseTokensResult.Config.UI.Scale) elseif FFlagSideSheetOpenPeoplePage and Frame.minimumCardWidth then Frame.minimumCardWidth * UseTokensResult.Config.UI.Scale else UseScaledValueResult
	local IsCompactCardLayout = nil
	local UseStateResult2 = nil
	local Callback = nil
	
	if FFlagSideSheetOpenPeoplePage then
		IsCompactCardLayout, UseStateResult2 = ReactModule.useState(false)
		Callback = ReactModule.useCallback(function(p1)
			-- upvalues: UseStateResult2 (ref), UseScaledValueResult (copy)
			UseStateResult2(p1 < UseScaledValueResult)
		end, { UseScaledValueResult })
	end
	local UseCardLayoutValuesModuleResult, UseCardLayoutValuesModuleResult2, UseCardLayoutValuesModuleResult3, UseCardLayoutValuesModuleResult4 = UseCardLayoutValuesModule()
	local UseStateResult, UseStateResult2_1 = ReactModule.useState(false)
	local UseSignalStateResult = SignalsReactModule.useSignalState(UseGetPeopleServiceModule("PeopleListStore").people)
	local UseMemoResult = ReactModule.useMemo(function(): boolean
		-- upvalues: UseStateResult (copy), Flag (upval), Frame (copy), ConstantsModule (upval), MaxNumUniversesExposedToCardTooltip (upval)
		if UseStateResult or Flag or not Frame.getUniversesExposedTo or not Frame.addUniverseToExposureList then
			return false
		end
		local Count = 0
		
		for _, Value in Frame.getUniversesExposedTo(ConstantsModule.PEOPLEPAGE.CARD_TOOLTIP.UNIVERSES_EXPOSED_TO_CARD_TOOLTIP) do
			if Value == game.GameId then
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
	end, {
		UseStateResult,
		Frame.getUniversesExposedTo,
		Frame.addUniverseToExposureList
	})
	local UseResult = ReactModule.useCallback(function()
		-- upvalues: Flag (upval), UseStateResult2_1 (copy)
		Flag = true
		UseStateResult2_1(true)
	end, {})
	ReactModule.useEffect(function()
		-- upvalues: UseResult (copy)
		return function()
			-- upvalues: UseResult (upval)
			UseResult()
		end
	end, {})
	
	return (ReactModule.createElement(VirtualizedGridModule, {
		scrollingFrameStore = Frame.scrollingFrameStore,
		itemWidth = UseCardLayoutValuesModuleResult,
		itemHeight = UseCardLayoutValuesModuleResult2,
		numColumns = UseCardLayoutValuesModuleResult3,
		gapSize = Medium,
		numItems = #UseSignalStateResult,
		layoutOrder = Frame.LayoutOrder,
		onContainerWidthChanged = ReactModule.useCallback(function(p1)
			-- upvalues: UseCardLayoutValuesModuleResult4 (copy), ResolveMinimumCardWidthModuleResult (copy), Medium (copy), FFlagSideSheetOpenPeoplePage (upval), Callback (ref)
			local UseCardLayoutValuesModuleResultResult = UseCardLayoutValuesModuleResult4(ResolveMinimumCardWidthModuleResult, p1, Medium)
			
			if FFlagSideSheetOpenPeoplePage then
				Callback(UseCardLayoutValuesModuleResultResult)
			end
		end, if FFlagSideSheetOpenPeoplePage then {
			UseCardLayoutValuesModuleResult4,
			Callback,
			ResolveMinimumCardWidthModuleResult,
			Medium
		} else { ResolveMinimumCardWidthModuleResult, Medium }),
		getElement = ReactModule.useCallback(function(A: number)
			-- upvalues: UseSignalStateResult (copy), ReactModule (upval), PersonCardModule (upval), UseCardLayoutValuesModuleResult (copy), UseMemoResult (copy), UseResult (copy), IsCompactCardLayout (ref)
			local UseSignalStateResultEntry = if A > 0 and A <= #UseSignalStateResult then UseSignalStateResult[A] else nil
			
			if UseSignalStateResultEntry then
				return ReactModule.createElement(PersonCardModule, {
					width = UseCardLayoutValuesModuleResult,
					person = UseSignalStateResultEntry,
					showTooltip = UseMemoResult,
					onDismissTooltip = UseResult,
					isCompactCardLayout = IsCompactCardLayout
				})
			else
				return nil
			end
		end, {
			UseSignalStateResult,
			UseMemoResult,
			UseResult,
			IsCompactCardLayout
		})
	}))
end)