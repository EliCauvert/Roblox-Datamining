-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.5ms ]]

local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local Parent = AvatarWorkshop.Parent
local ReactModule = require(Parent.React)
local FoundationModule = require(Parent.Foundation)
local UseTokensFunction = FoundationModule.Hooks.useTokens
local Visibility = FoundationModule.Enums.Visibility
local ItemSlotCardModule = require(AvatarWorkshop.Components.ItemSlots.ItemSlotCard)
local GetSlotsHiddenOnScrollModule = require(AvatarWorkshop.Utils.getSlotsHiddenOnScroll)
local ItemSlotsLayoutContextModule = require(script.Parent.ItemSlotsLayoutContext)
local UseSlidingOffsetModule = require(script.Parent.useSlidingOffset)
local v1 = 0

return function(p1)
	-- upvalues: UseTokensFunction (copy), ReactModule (copy), v1 (ref), GetSlotsHiddenOnScrollModule (copy), UseSlidingOffsetModule (copy), ItemSlotCardModule (copy), FoundationModule (copy), ItemSlotsLayoutContextModule (copy), Visibility (copy)
	local UseTokensResult = UseTokensFunction()
	local UseRefResult = ReactModule.useRef(nil)
	local UseStateResult, UseStateResult2 = ReactModule.useState(v1)
	local UseStateResult1, UseStateResult2_1 = ReactModule.useState(false)
	local UseRefResult1 = ReactModule.useRef(GetSlotsHiddenOnScrollModule.getInitialState())
	local UseResult = ReactModule.useCallback(function(Frame)
		-- upvalues: v1 (upval), UseStateResult2 (copy)
		local Y = Frame.AbsoluteSize.Y
		
		if Y ~= 0 then
			v1 = Y
			UseStateResult2(Y)
		end
	end, {})
	local UseResult1 = ReactModule.useCallback(function(ScrollFrame)
		-- upvalues: GetSlotsHiddenOnScrollModule (upval), UseRefResult1 (copy), UseStateResult (copy), UseStateResult2_1 (copy)
		local NextState = GetSlotsHiddenOnScrollModule.getNextState(UseRefResult1.current, ScrollFrame.CanvasPosition.Y, ScrollFrame.AbsoluteCanvasSize.Y - ScrollFrame.AbsoluteWindowSize.Y, UseStateResult)
		UseRefResult1.current = NextState
		UseStateResult2_1(NextState.isHidden)
	end, { UseStateResult })
	local UseResult2 = ReactModule.useCallback(function()
		-- upvalues: UseRefResult1 (copy), GetSlotsHiddenOnScrollModule (upval), UseStateResult2_1 (copy)
		UseRefResult1.current = GetSlotsHiddenOnScrollModule.getInitialState()
		UseStateResult2_1(false)
	end, {})
	ReactModule.useEffect(function()
		-- upvalues: UseResult2 (copy)
		UseResult2()
	end, { p1.contentKey, UseResult2 })
	UseSlidingOffsetModule(UseRefResult, if UseStateResult1 then -UseStateResult else 0, UseStateResult1)
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: UseStateResult (copy), UseStateResult1 (copy), UseResult1 (copy), UseResult2 (copy)
		return {
			contentInsetTop = UseStateResult,
			isRowHidden = UseStateResult1,
			onContentScrolled = UseResult1,
			showRow = UseResult2
		}
	end, { UseStateResult, UseStateResult1, UseResult1, UseResult2 })
	local Data = {
		Padding = ReactModule.createElement("UIPadding", {
			PaddingTop = UDim.new(0, UseTokensResult.Padding.Medium),
			PaddingBottom = UDim.new(0, UseTokensResult.Padding.Medium),
			PaddingLeft = UDim.new(0, UseTokensResult.Padding.XLarge),
			PaddingRight = UDim.new(0, UseTokensResult.Padding.XLarge)
		})
	}
	
	for LayoutOrder, Slot in p1.slots do
		Data[tostring(Slot.id)] = ReactModule.createElement(ItemSlotCardModule, {
			id = Slot.id,
			text = Slot.text,
			slotType = Slot.slotType,
			slotContent = Slot.content,
			onActivated = p1.onSlotActivated,
			selected = p1.activeSlotIds[Slot.id] == true,
			LayoutOrder = LayoutOrder
		})
	end
	return ReactModule.createElement(FoundationModule.View, { tag = "size-full clip" }, {
		ContentContainer = ReactModule.createElement(FoundationModule.View, { tag = "size-full", ZIndex = 1 }, {
			Provider = ReactModule.createElement(ItemSlotsLayoutContextModule.Provider, { value = UseMemoResult }, p1.children)
		}),
		SlotsContainer = ReactModule.createElement(FoundationModule.View, {
			tag = "size-full-0 auto-y bg-surface-100",
			ZIndex = 2,
			onAbsoluteSizeChanged = UseResult,
			ref = UseRefResult,
			testId = p1.testId
		}, {
			Slots = ReactModule.createElement(FoundationModule.ScrollView, {
				tag = "size-full-0 auto-y bg-shift-100",
				layout = {
					FillDirection = Enum.FillDirection.Horizontal,
					Padding = UDim.new(0, UseTokensResult.Gap.Small),
					SortOrder = Enum.SortOrder.LayoutOrder
				},
				scroll = {
					AutomaticSize = Enum.AutomaticSize.Y,
					AutomaticCanvasSize = Enum.AutomaticSize.X,
					CanvasSize = UDim2.fromScale(0, 0),
					ScrollingDirection = Enum.ScrollingDirection.X,
					scrollBarVisibility = Visibility.None
				}
			}, Data)
		})
	})
end