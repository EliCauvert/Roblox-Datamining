-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 4.3ms ]]

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local FoundationModule = require(Parent.Foundation)
local ReactModule = require(Parent.React)
local ReactOtterModule = require(Parent.ReactOtter)
local _ = require(script.Parent.BuildChatCarouselTypes)
local BuildChatCarouselSnapModule = require(script.Parent.buildChatCarouselSnap)
local UseBuildChatCarouselDragModule = require(script.Parent.useBuildChatCarouselDrag)
local FFlagBuildChatCardCarouselTelemetryModule = require(BuildExperience.Flags.FFlagBuildChatCardCarouselTelemetry)
local UseTokensFunction = FoundationModule.Hooks.useTokens
local Config = { frequency = 3, dampingRatio = 1 }

return function(Frame)
	-- upvalues: UseTokensFunction (copy), ReactModule (copy), ReactOtterModule (copy), BuildChatCarouselSnapModule (copy), Config (copy), FFlagBuildChatCardCarouselTelemetryModule (copy), UseBuildChatCarouselDragModule (copy)
	local Medium = UseTokensFunction().Gap.Medium
	local CountCards = #Frame.cards
	local UseStateResult, UseStateResult2 = ReactModule.useState(1)
	local UseStateResult1, UseStateResult2_1 = ReactModule.useState(Vector2.zero)
	local MaxResult = UseStateResult1:Max(Vector2.zero)
	local UseAnimatedBindingResult, UseAnimatedBindingResult2 = ReactOtterModule.useAnimatedBinding(0)
	local UseRefResult = ReactModule.useRef(0)
	local UseRefResult1 = ReactModule.useRef(1)
	local UseRefResult2 = ReactModule.useRef(false)
	local UseRefResult3 = ReactModule.useRef({
		selectedIndex = 1,
		selectedKeyIndex = 1,
		selectedKey = if Frame.cards[1] == nil then nil else Frame.cards[1].key,
		cards = Frame.cards,
		setComposerText = Frame.setComposerText,
		onSelectedIndexChanged = Frame.onSelectedIndexChanged,
		cardWidth = MaxResult.X
	})
	UseRefResult3.current.cards = Frame.cards
	UseRefResult3.current.setComposerText = Frame.setComposerText
	UseRefResult3.current.onSelectedIndexChanged = Frame.onSelectedIndexChanged
	UseRefResult3.current.cardWidth = MaxResult.X
	local UseResult = ReactModule.useCallback(function(p1)
		-- upvalues: UseRefResult3 (copy), BuildChatCarouselSnapModule (upval), Medium (copy)
		return BuildChatCarouselSnapModule.offsetForIndex(p1, UseRefResult3.current.cardWidth, Medium)
	end, { Medium })
	local UseResult1 = ReactModule.useCallback(function(p1, p2)
		-- upvalues: UseResult (copy), UseAnimatedBindingResult2 (copy), ReactOtterModule (upval), Config (upval)
		local UseResultResult = UseResult(p1)
		
		if p2 then
			UseAnimatedBindingResult2((ReactOtterModule.instant(UseResultResult)))
		else
			UseAnimatedBindingResult2((ReactOtterModule.spring(UseResultResult, Config)))
		end
	end, { UseResult, UseAnimatedBindingResult2 })
	local UseResult2 = ReactModule.useCallback(function(p1, p2)
		-- upvalues: UseRefResult3 (copy), BuildChatCarouselSnapModule (upval), UseResult1 (copy), FFlagBuildChatCardCarouselTelemetryModule (upval), UseStateResult2 (copy)
		local Current = UseRefResult3.current
		local ClampIndexResult = BuildChatCarouselSnapModule.clampIndex(p1, #Current.cards)
		UseResult1(ClampIndexResult, false)
		
		if ClampIndexResult ~= Current.selectedIndex then
			local SelectedIndex = if FFlagBuildChatCardCarouselTelemetryModule then Current.selectedIndex else nil
			Current.selectedIndex = ClampIndexResult
			UseStateResult2(ClampIndexResult)
			
			if Current.onSelectedIndexChanged ~= nil then
				if SelectedIndex == nil then
					Current.onSelectedIndexChanged(ClampIndexResult, #Current.cards)
				else
					Current.onSelectedIndexChanged(ClampIndexResult, #Current.cards, SelectedIndex)
				end
			end
			local Card = Current.cards[ClampIndexResult]
			Current.selectedKey = if Card == nil then nil else Card.key
			Current.selectedKeyIndex = ClampIndexResult
			
			if Card ~= nil and Card.onSelected ~= nil then
				Card.onSelected(Current.setComposerText)
			end
		elseif p2 and Current.onSelectedIndexChanged ~= nil then
			Current.onSelectedIndexChanged(ClampIndexResult, #Current.cards)
		end
	end, { UseResult1 })
	ReactModule.useEffect(function()
		-- upvalues: UseRefResult3 (copy), BuildChatCarouselSnapModule (upval), CountCards (copy), UseStateResult2 (copy), UseResult1 (copy)
		local Current = UseRefResult3.current
		local ClampIndexResult = BuildChatCarouselSnapModule.clampIndex(Current.selectedIndex, CountCards)
		
		if ClampIndexResult ~= Current.selectedIndex then
			Current.selectedIndex = ClampIndexResult
			UseStateResult2(ClampIndexResult)
		end
		UseResult1(ClampIndexResult, true)
	end, { MaxResult.X, CountCards, UseResult1 })
	ReactModule.useEffect(function()
		-- upvalues: UseRefResult3 (copy), CountCards (copy)
		local Current = UseRefResult3.current
		
		if Current.onSelectedIndexChanged ~= nil then
			Current.onSelectedIndexChanged(Current.selectedIndex, CountCards)
		end
	end, { CountCards })
	local Card = Frame.cards[UseStateResult]
	local Key = if Card == nil then nil else Card.key
	ReactModule.useEffect(function()
		-- upvalues: UseRefResult3 (copy), Key (copy), UseStateResult (copy)
		local Current = UseRefResult3.current
		
		if Key == Current.selectedKey then return end
		local IsSelectedKeyIndexMatch = Current.selectedKeyIndex == UseStateResult
		Current.selectedKey = Key
		Current.selectedKeyIndex = UseStateResult
		local Card = Current.cards[UseStateResult]
		
		if IsSelectedKeyIndexMatch and Card ~= nil and Card.onSelected ~= nil then
			Card.onSelected(Current.setComposerText)
		end
	end, { Key, UseStateResult })
	
	return {
		LayoutOrder = Frame.LayoutOrder,
		testId = Frame.testId,
		cards = Frame.cards,
		selectedIndex = UseStateResult,
		cardSize = MaxResult,
		stripOffset = UseAnimatedBindingResult,
		onViewportSizeChanged = ReactModule.useCallback(function(Frame)
			-- upvalues: UseStateResult2_1 (copy)
			UseStateResult2_1(Frame.AbsoluteSize)
		end, {}),
		onDragInputBegan = UseBuildChatCarouselDragModule({
			onDragStarted = function()
				-- upvalues: UseRefResult3 (copy), UseAnimatedBindingResult (copy), UseRefResult (copy), UseRefResult1 (copy), BuildChatCarouselSnapModule (upval), Medium (copy), UseRefResult2 (copy), UseAnimatedBindingResult2 (copy), ReactOtterModule (upval)
				local Current = UseRefResult3.current
				local Value = UseAnimatedBindingResult:getValue()
				UseRefResult.current = Value
				UseRefResult1.current = if Current.cardWidth > 0 then BuildChatCarouselSnapModule.nearestIndexForOffset(Value, Current.cardWidth + Medium, #Current.cards) else Current.selectedIndex
				UseRefResult2.current = false
				UseAnimatedBindingResult2((ReactOtterModule.instant(Value)))
			end,
			onDragChanged = function(p1)
				-- upvalues: UseRefResult3 (copy), UseRefResult2 (copy), UseResult (copy), UseRefResult1 (copy), UseRefResult (copy), BuildChatCarouselSnapModule (upval), UseAnimatedBindingResult2 (copy), ReactOtterModule (upval)
				local Current = UseRefResult3.current
				UseRefResult2.current = true
				local UseResultResult = UseResult(UseRefResult1.current)
				UseAnimatedBindingResult2((ReactOtterModule.instant(UseResultResult + BuildChatCarouselSnapModule.applyEdgeResistance(UseRefResult.current + p1 - UseResultResult, UseRefResult1.current, #Current.cards))))
			end,
			onDragEnded = function(p1, p2)
				-- upvalues: UseRefResult3 (copy), UseRefResult2 (copy), UseResult2 (copy), UseRefResult (copy), UseResult (copy), UseRefResult1 (copy), BuildChatCarouselSnapModule (upval), Medium (copy)
				local Current = UseRefResult3.current
				
				if UseRefResult2.current then
					UseResult2(BuildChatCarouselSnapModule.resolveSnapIndex(UseRefResult1.current, UseRefResult.current + p1 - UseResult(UseRefResult1.current), p2, Current.cardWidth + Medium, #Current.cards, p1), true)
				else
					UseResult2(Current.selectedIndex)
				end
			end
		})
	}
end