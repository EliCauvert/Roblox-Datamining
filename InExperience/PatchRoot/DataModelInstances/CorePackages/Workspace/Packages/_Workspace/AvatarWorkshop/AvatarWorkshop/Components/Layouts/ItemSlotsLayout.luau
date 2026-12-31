local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local Parent = AvatarWorkshop.Parent
local ReactModule = require(Parent.React)
local FoundationModule = require(Parent.Foundation)
local UseTokensFunction = FoundationModule.Hooks.useTokens
local Visibility = FoundationModule.Enums.Visibility
local FFlagAvatarWorkshopGamepadSupportModule = require(AvatarWorkshop.Flags.FFlagAvatarWorkshopGamepadSupport)
local UseIsSelectionWithinModule = require(AvatarWorkshop.Hooks.useIsSelectionWithin)
local ItemSlotCardModule = require(AvatarWorkshop.Components.ItemSlots.ItemSlotCard)
local GetSlotsHiddenOnScrollModule = require(AvatarWorkshop.Utils.getSlotsHiddenOnScroll)
local ItemSlotsLayoutContextModule = require(script.Parent.ItemSlotsLayoutContext)
local UseSlidingOffsetModule = require(script.Parent.useSlidingOffset)
local v1 = 0

return function(p1)
	-- upvalues: UseTokensFunction (copy), ReactModule (copy), v1 (ref), GetSlotsHiddenOnScrollModule (copy), FFlagAvatarWorkshopGamepadSupportModule (copy), UseIsSelectionWithinModule (copy), UseSlidingOffsetModule (copy), ItemSlotCardModule (copy), FoundationModule (copy), ItemSlotsLayoutContextModule (copy), Visibility (copy)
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
			
			return
		end
	end, {})
	local UseRefResult2 = if FFlagAvatarWorkshopGamepadSupportModule then ReactModule.useRef(nil) else nil
	local Current = false
	local UseRefResult3 = if FFlagAvatarWorkshopGamepadSupportModule then ReactModule.useRef(false) else nil
	
	if FFlagAvatarWorkshopGamepadSupportModule then
		Current = UseIsSelectionWithinModule(UseRefResult2)
		UseRefResult3.current = Current
	end
	local UseResult1 = ReactModule.useCallback(function(ScrollFrame)
		-- upvalues: FFlagAvatarWorkshopGamepadSupportModule (upval), UseRefResult3 (copy), UseRefResult1 (copy), GetSlotsHiddenOnScrollModule (upval), UseStateResult2_1 (copy), UseStateResult (copy)
		if FFlagAvatarWorkshopGamepadSupportModule and UseRefResult3.current then
			UseRefResult1.current = GetSlotsHiddenOnScrollModule.getInitialState()
			UseStateResult2_1(false)
			
			return
		else
			local NextState = GetSlotsHiddenOnScrollModule.getNextState(UseRefResult1.current, ScrollFrame.CanvasPosition.Y, ScrollFrame.AbsoluteCanvasSize.Y - ScrollFrame.AbsoluteWindowSize.Y, UseStateResult)
			UseRefResult1.current = NextState
			UseStateResult2_1(NextState.isHidden)
		end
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
	local NoCurrent = if FFlagAvatarWorkshopGamepadSupportModule then UseStateResult1 and not Current else UseStateResult1
	UseSlidingOffsetModule(UseRefResult, if NoCurrent then -UseStateResult else 0, NoCurrent)
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: UseStateResult (copy), NoCurrent (ref), UseResult1 (copy), UseResult2 (copy)
		return {
			contentInsetTop = UseStateResult,
			isRowHidden = NoCurrent,
			onContentScrolled = UseResult1,
			showRow = UseResult2
		}
	end, { UseStateResult, NoCurrent, UseResult1, UseResult2 })
	local config = {
		Padding = ReactModule.createElement("UIPadding", {
			PaddingTop = UDim.new(0, UseTokensResult.Padding.Medium),
			PaddingBottom = UDim.new(0, UseTokensResult.Padding.Medium),
			PaddingLeft = UDim.new(0, UseTokensResult.Padding.XLarge),
			PaddingRight = UDim.new(0, UseTokensResult.Padding.XLarge)
		})
	}
	
	for LayoutOrder, slot in p1.slots do
		config[tostring(slot.id)] = ReactModule.createElement(ItemSlotCardModule, {
			id = slot.id,
			text = slot.text,
			slotType = slot.slotType,
			slotContent = slot.content,
			onActivated = p1.onSlotActivated,
			selected = p1.activeSlotIds[slot.id] == true,
			LayoutOrder = LayoutOrder
		})
	end
	return ReactModule.createElement(FoundationModule.View, {
		tag = "size-full clip",
		ref = if FFlagAvatarWorkshopGamepadSupportModule then UseRefResult2 else nil
	}, {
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
			}, config)
		})
	})
end