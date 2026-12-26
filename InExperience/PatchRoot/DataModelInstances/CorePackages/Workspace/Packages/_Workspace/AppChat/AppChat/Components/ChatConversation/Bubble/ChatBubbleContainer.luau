-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 5.6ms ]]

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local ReactModule = require(Parent.React)
local UIBloxModule = require(Parent.UIBlox)
local ColorSystem = UIBloxModule.Common.Style.ColorSystem
local CryoModule = require(Parent.Cryo)
local ChatBubbleEnumModule = require(script.Parent.ChatBubbleEnum)
local ChatBubbleGroupableModule = require(script.Parent.ChatBubbleGroupable)
local UseStyleFunction = UIBloxModule.Core.Style.useStyle
local UseSelectedThemeFunction = require(Parent.RoactUtils).Hooks.useSelectedTheme
local RepliedToMarkerModule = require(script.Parent.RepliedToMarker)
local FocusedBubbleContextModule = require(script.Parent.FocusedBubbleContext)
local FoundationModule = require(Parent.Foundation)
local UseTokensFunction = FoundationModule.Hooks.useTokens
local UseCursorFunction = FoundationModule.Hooks.useCursor
local ColorMode = FoundationModule.Enums.ColorMode
local UnfilteredMessageColorConfigModule = require(AppChat.Flags.unfilteredMessageColorConfig)
local FFlagAppChatConsoleFocusFixesModule = require(AppChat.Flags.FFlagAppChatConsoleFocusFixes)
local FFlagAppChatBubbleThemeTokensModule = require(AppChat.Flags.FFlagAppChatBubbleThemeTokens)
local FFlagAppChatEnableReactions = require(Parent.SharedFlags).FFlagAppChatEnableReactions
local BubbleVariants = ChatBubbleEnumModule.BUBBLE_VARIANTS
local Map = {
	isIncoming = false,
	hasTail = false,
	padding = 12,
	LayoutOrder = 0,
	isPending = false,
	isAssetCard = false,
	isRepliedTo = false,
	isPressed = false,
	isLastMessageInMessageGroup = false,
	[ReactModule.Change.AbsoluteSize] = function(_) end
}

return ReactModule.memo(function(p1)
	-- upvalues: CryoModule (copy), Map (copy), UseTokensFunction (copy), UseCursorFunction (copy), FFlagAppChatConsoleFocusFixesModule (copy), FoundationModule (copy), UseStyleFunction (copy), UseSelectedThemeFunction (copy), ReactModule (copy), FFlagAppChatEnableReactions (copy), FocusedBubbleContextModule (copy), FFlagAppChatBubbleThemeTokensModule (copy), ColorMode (copy), ColorSystem (copy), UnfilteredMessageColorConfigModule (copy), BubbleVariants (copy), ChatBubbleEnumModule (copy), ChatBubbleGroupableModule (copy), RepliedToMarkerModule (copy)
	local JoinResult = CryoModule.Dictionary.join(Map, p1)
	local UseTokensResult = UseTokensFunction()
	local UseCursorResult = UseCursorFunction(if FFlagAppChatConsoleFocusFixesModule then { radius = UDim.new(0, UseTokensResult.Size.Size_500) } else FoundationModule.Enums.CursorType.RoundedSlot)
	local UseStyleResult = UseStyleFunction()
	local Children = JoinResult.children or {}
	local IsIncoming = JoinResult.isIncoming
	local IsPending = JoinResult.isPending
	local UseSelectedThemeResult = UseSelectedThemeFunction()
	local UseStateResult, UseStateResult2 = ReactModule.useState(UseStyleResult.Theme.UIDefault)
	local UseContextResult = if FFlagAppChatEnableReactions then ReactModule.useContext(FocusedBubbleContextModule) else nil
	
	local function setBubbleStyle()
		-- upvalues: JoinResult (copy), FFlagAppChatBubbleThemeTokensModule (upval), UseTokensResult (copy), UseSelectedThemeResult (copy), ColorMode (upval), ColorSystem (upval), IsIncoming (copy), UseStateResult2 (copy)
		UseStateResult2(if JoinResult.isRepliedTo and FFlagAppChatBubbleThemeTokensModule then {
			Color = UseTokensResult.Color.Shift.Shift_200.Color3,
			Transparency = UseTokensResult.Color.Shift.Shift_200.Transparency
		} elseif JoinResult.isRepliedTo then {
			Transparency = 0,
			Color = if UseSelectedThemeResult == string.lower(ColorMode.Light) then ColorSystem.Gray[30] else ColorSystem.Gray[90]
		} elseif JoinResult.isAssetCard then {
			Color = UseTokensResult.Color.Shift.Shift_400.Color3,
			Transparency = UseTokensResult.Color.Shift.Shift_400.Transparency
		} elseif IsIncoming then {
			Color = UseTokensResult.Color.Shift.Shift_400.Color3,
			Transparency = UseTokensResult.Color.Shift.Shift_400.Transparency
		} else {
			Color = UseTokensResult.Color.System.Emphasis.Color3,
			Transparency = UseTokensResult.Color.System.Emphasis.Transparency
		})
	end
	
	local function setPressedBubbleStyle()
		-- upvalues: JoinResult (copy), FFlagAppChatBubbleThemeTokensModule (upval), IsIncoming (copy), UseTokensResult (copy), UseStateResult2 (copy), UseSelectedThemeResult (copy), ColorMode (upval), ColorSystem (upval), UnfilteredMessageColorConfigModule (upval)
		if JoinResult.isRepliedTo or JoinResult.isPending then return end
		if not FFlagAppChatBubbleThemeTokensModule then
			UseStateResult2(if IsIncoming then {
				Transparency = 0.35,
				Color = if UseSelectedThemeResult == string.lower(ColorMode.Light) then ColorSystem.Gray[50] else ColorSystem.Gray[70]
			} elseif JoinResult.isAssetCard then {
				Transparency = 0.4,
				Color = if UseSelectedThemeResult == string.lower(ColorMode.Light) then ColorSystem.Gray[50] else ColorSystem.Gray[70]
			} else {
				Color = if UseSelectedThemeResult == ColorMode.Light then UnfilteredMessageColorConfigModule.UnfilteredMessagePressedLightColor3 else UnfilteredMessageColorConfigModule.UnfilteredMessagePressedDarkColor3,
				Transparency = UnfilteredMessageColorConfigModule.UnfilteredMessageTransparency
			})
			
			return
		end
		local Properties = nil
		if IsIncoming or JoinResult.isAssetCard then
			local Press = UseTokensResult.Color.State.Press
			Properties = { Color = Press.Color3, Transparency = Press.Transparency }
		else
			Properties = {
				Color = UseTokensResult.Color.Extended.Blue.Blue_1000.Color3,
				Transparency = UseTokensResult.Color.Extended.Blue.Blue_1000.Transparency
			}
		end
		UseStateResult2(Properties)
	end
	
	ReactModule.useLayoutEffect(function()
		-- upvalues: JoinResult (copy), setPressedBubbleStyle (copy), setBubbleStyle (copy)
		if JoinResult.isPressed then
			setPressedBubbleStyle()
		else
			setBubbleStyle()
		end
	end, {
		JoinResult.isPressed, JoinResult.isRepliedTo, UseSelectedThemeResult,
		IsIncoming, IsPending, JoinResult.isAssetCard
	})
	
	local function getBubbleVariant(p2, p3, p4)
		-- upvalues: BubbleVariants (upval)
		return if p2 and p3 or p4 then BubbleVariants.SINGLE elseif p2 then BubbleVariants.TOP elseif p3 then BubbleVariants.BOTTOM else BubbleVariants.MIDDLE
	end
	
	local Properties = if UseContextResult then {
		Transparency = 0,
		Color3 = UseTokensResult.Color.Surface.Surface_0.Color3:Lerp(UseStateResult.Color, 1 - UseStateResult.Transparency)
	} else {
		Color3 = UseStateResult.Color,
		Transparency = UseStateResult.Transparency
	}
	local CreateElementFunction1 = ReactModule.createElement
	local View = FoundationModule.View
	local Data = {
		tag = "size-0-0 auto-xy",
		BackgroundTransparency = 1,
		LayoutOrder = JoinResult.LayoutOrder,
		selection = {
			Selectable = not FFlagAppChatConsoleFocusFixesModule or not JoinResult.isRepliedTo,
			SelectionImageObject = UseCursorResult
		},
		layout = {
			FillDirection = Enum.FillDirection.Horizontal,
			HorizontalAlignment = IsIncoming and Enum.HorizontalAlignment.Left or Enum.HorizontalAlignment.Right,
			Padding = UDim.new(0, ChatBubbleEnumModule.REPLIED_TO_MARKER_GAP)
		},
		ref = if FFlagAppChatConsoleFocusFixesModule then JoinResult.bubbleRef else nil
	}
	local T = {}
	local CreateElementFunction = ReactModule.createElement
	local Data1 = {
		layoutOrder = 1,
		alignment = IsIncoming and Enum.HorizontalAlignment.Left or Enum.HorizontalAlignment.Right,
		children = Children,
		imageStyle = Properties,
		padding = JoinResult.padding
	}
	local Single = nil
	
	if UseContextResult and UseContextResult.isUngrouped then
		Single = BubbleVariants.SINGLE
	else
		local HasTail = JoinResult.hasTail
		local IsLastMessageInMessageGroup = JoinResult.isLastMessageInMessageGroup
		local IsRepliedTo = JoinResult.isRepliedTo
		Single = if HasTail and IsLastMessageInMessageGroup then BubbleVariants.SINGLE elseif IsRepliedTo then BubbleVariants.SINGLE elseif HasTail then BubbleVariants.TOP elseif IsLastMessageInMessageGroup then BubbleVariants.BOTTOM else BubbleVariants.MIDDLE
	end
	Data1.variant = Single
	T.bubble = CreateElementFunction(ChatBubbleGroupableModule, Data1)
	T.repliedToMarker = if JoinResult.isRepliedTo then ReactModule.createElement(RepliedToMarkerModule, {
		isIncoming = IsIncoming,
		layoutOrder = if JoinResult.isIncoming then 0 else 2
	}) else nil
	
	return CreateElementFunction1(View, Data, T)
end)