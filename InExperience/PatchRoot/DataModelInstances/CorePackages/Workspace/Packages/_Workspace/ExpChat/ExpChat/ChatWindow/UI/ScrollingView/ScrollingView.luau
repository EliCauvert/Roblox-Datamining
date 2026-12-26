-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.2ms ]]

local ExpChat = script:FindFirstAncestor("ExpChat")
local Parent = ExpChat.Parent
local RoactModule = require(Parent.Roact)
local Dictionary = require(Parent.llama).Dictionary
local ExpChatSharedModule = require(Parent.ExpChatShared)
local FFlagExpChatEnableV2ChatWindowModule = require(ExpChat.Flags.FFlagExpChatEnableV2ChatWindow)
local GetFFlagTextChatEnableUniverseChatTabsFunction = ExpChatSharedModule.Flags.GetFFlagTextChatEnableUniverseChatTabs
local BottomLockedScrollViewV3Module = require(ExpChat.ChatWindow.UI.BottomLockedScrollViewV3)
local ScrollingView = RoactModule.PureComponent:extend("ScrollingView")
ScrollingView.defaultProps = {}

function ScrollingView.render(p1)
	-- upvalues: FFlagExpChatEnableV2ChatWindowModule (copy), GetFFlagTextChatEnableUniverseChatTabsFunction (copy), RoactModule (copy), BottomLockedScrollViewV3Module (copy), Dictionary (copy)
	local Data = if FFlagExpChatEnableV2ChatWindowModule then {
		showTranslationButton = p1.props.showTranslationButton,
		chatWindowSettings = p1.props.chatWindowSettings,
		textTransparency = p1.props.textTransparency,
		onTextMessageLabelButtonActivated = p1.props.onTextMessageLabelButtonActivated,
		isSpatialUIEnabled = p1.props.isSpatialUIEnabled,
		chatWindowTransparencyBindable = p1.props.chatWindowTransparencyBindable,
		visible = p1.props.visible,
		selectedChannelName = if GetFFlagTextChatEnableUniverseChatTabsFunction() then p1.props.selectedChannelName else nil,
		historicalMessageCountSignal = p1.props.historicalMessageCountSignal
	} else {}
	Data.messageComponentsSignal = p1.props.messageComponentsSignal
	
	return RoactModule.createElement("ImageButton", {
		BackgroundTransparency = 1,
		Selectable = false,
		Size = p1.props.size
	}, {
		bottomLockedScrollView = RoactModule.createElement(BottomLockedScrollViewV3Module, Dictionary.join({
			Size = UDim2.fromScale(1, 1),
			isChannelBarVisible = p1.props.isChannelBarVisible,
			scrollResetKey = p1.props.scrollResetKey,
			scrollToTopOnReset = p1.props.scrollToTopOnReset,
			onCanvasPositionChanged = p1.props.onCanvasPositionChanged,
			contentTopPadding = p1.props.contentTopPadding
		}, Data))
	})
end

return ScrollingView