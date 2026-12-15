local ExpChat = script:FindFirstAncestor("ExpChat")
local Parent = ExpChat.Parent
local ReactModule = require(Parent.React)
local ExpChatSharedModule = require(Parent.ExpChatShared)
local UseCursorFunction = require(Parent.UIBlox).App.SelectionCursor.useCursor
local ConfigModule = require(ExpChat.Config)
local GetFFlagTextChatEnableUniverseChatTabsFunction = ExpChatSharedModule.Flags.GetFFlagTextChatEnableUniverseChatTabs
local FFlagExpChatChannelChipMaxWidthModule = require(ExpChat.Flags.FFlagExpChatChannelChipMaxWidth)

return function(p1)
	-- upvalues: UseCursorFunction (copy), GetFFlagTextChatEnableUniverseChatTabsFunction (copy), ReactModule (copy), ConfigModule (copy), FFlagExpChatChannelChipMaxWidthModule (copy)
	local UseCursorResult = UseCursorFunction()
	local v1 = (p1.targetTextChannelDisplayName or "") ~= ""
	local NoDeveloperChannelTabsEnabled: boolean = GetFFlagTextChatEnableUniverseChatTabsFunction() and not p1.developerChannelTabsEnabled
	local TextButton = ReactModule.createElement("TextButton", {
		AutomaticSize = Enum.AutomaticSize.XY,
		BackgroundTransparency = 1,
		Font = ConfigModule.ChatInputBarFont,
		SelectionImageObject = UseCursorResult,
		Size = UDim2.fromScale(0, 1),
		Text = p1.targetTextChannelDisplayName or "",
		TextColor3 = ConfigModule.ChatInputBarTextColor3,
		TextSize = ConfigModule.ChatInputBarTextSize,
		TextTransparency = p1.transparency or 1,
		TextTruncate = if FFlagExpChatChannelChipMaxWidthModule then Enum.TextTruncate.SplitWord else nil,
		TextWrapped = not FFlagExpChatChannelChipMaxWidthModule,
		Visible = v1 and (not p1.isChannelBarVisible or NoDeveloperChannelTabsEnabled),
		[ReactModule.Change.AbsoluteSize] = p1.onAbsoluteSizeChanged,
		[ReactModule.Event.Activated] = p1.onChannelChipActivated
	}, if FFlagExpChatChannelChipMaxWidthModule then {
		FlexItem = ReactModule.createElement("UIFlexItem", { FlexMode = Enum.UIFlexMode.Shrink })
	} else nil)
	
	return if FFlagExpChatChannelChipMaxWidthModule then ReactModule.createElement("Frame", {
		BackgroundTransparency = 1,
		AutomaticSize = Enum.AutomaticSize.Y,
		Size = UDim2.fromScale(0.4, 0)
	}, {
		Layout = ReactModule.createElement("UIListLayout", {
			FillDirection = Enum.FillDirection.Horizontal,
			SortOrder = Enum.SortOrder.LayoutOrder
		}),
		Chip = TextButton
	}) else TextButton
end