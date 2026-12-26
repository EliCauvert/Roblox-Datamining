-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 5.5ms ]]

local ExpChat = script:FindFirstAncestor("ExpChat")
local Parent = ExpChat.Parent
local RoactModule = require(Parent.Roact)
local List = require(Parent.llama).List
local ExpChatSharedModule = require(Parent.ExpChatShared)
local ChatBubbleModule = require(ExpChat.BubbleChat.ChatBubble)
local BorderlessBubbleChatModule = require(ExpChat.BubbleChat.BorderlessBubbleChat)
local IsBorderlessBubbleChatMessageModule = require(ExpChat.BubbleChat.Helpers.isBorderlessBubbleChatMessage)
local GetBubbleChatDisplayTextModule = require(ExpChat.BubbleChat.Helpers.getBubbleChatDisplayText)
local GetBubbleChatStartTimeMillisModule = require(ExpChat.BubbleChat.Helpers.getBubbleChatStartTimeMillis)
local ApplyBubbleChatMessagePropertiesTextModule = require(ExpChat.BubbleChat.Helpers.applyBubbleChatMessagePropertiesText)
local GlobalFlagsModule = require(ExpChat.GlobalFlags)
local BubbleChatList = RoactModule.PureComponent:extend("BubbleChatList")
local GetFFlagChatTranslationUIEnabledBubbleChatModule = require(ExpChat.Flags.getFFlagChatTranslationUIEnabledBubbleChat)
local GetFFlagExpChatUseUpdatedMessageRenderedModule = require(ExpChat.Flags.getFFlagExpChatUseUpdatedMessageRendered)
local FFlagExpChatPresetChatEnabled = ExpChatSharedModule.Flags.FFlagExpChatPresetChatEnabled
local IsBorderlessBubbleChatEnabledModule = require(ExpChat.isBorderlessBubbleChatEnabled)

function BubbleChatList.getDerivedStateFromProps(p1, p2)
	-- upvalues: IsBorderlessBubbleChatEnabledModule (copy), List (copy), IsBorderlessBubbleChatMessageModule (copy), GetFFlagChatTranslationUIEnabledBubbleChatModule (copy), FFlagExpChatPresetChatEnabled (copy), GetFFlagExpChatUseUpdatedMessageRenderedModule (copy), GetBubbleChatDisplayTextModule (copy), GetBubbleChatStartTimeMillisModule (copy)
	local Bubbles = {}
	local Message = if IsBorderlessBubbleChatEnabledModule() then p1.messages[#p1.messages] else nil
	
	if p2.bubbles then
		for _, Bubble in ipairs(p2.bubbles) do
			if not List.findWhere(p1.messages, function(p3, _): boolean
				-- upvalues: Bubble (copy)
				return p3.messageId == Bubble.messageId
			end) and (not IsBorderlessBubbleChatEnabledModule() or (Message == nil or not Bubble.isBorderless and not IsBorderlessBubbleChatMessageModule(Message))) then
				table.insert(Bubbles, {
					fadingOut = true,
					messageId = Bubble.messageId,
					isBorderless = if IsBorderlessBubbleChatEnabledModule() then Bubble.isBorderless else nil,
					borderlessText = if IsBorderlessBubbleChatEnabledModule() and Bubble.isBorderless then Bubble.borderlessText else nil,
					borderlessReceivedAtMillis = if IsBorderlessBubbleChatEnabledModule() and Bubble.isBorderless then Bubble.borderlessReceivedAtMillis else nil
				})
			end
		end
	end
	for _, Message1 in ipairs(p1.messages) do
		local Number: number? = tonumber(tostring(Message1.timestamp):sub(-9))
		local IsBorderlessBubbleChatMessageModule1 = if IsBorderlessBubbleChatEnabledModule() then IsBorderlessBubbleChatMessageModule(Message1) else nil
		table.insert(Bubbles, {
			fadingOut = false,
			messageId = Message1.messageId,
			text = Message1.text,
			translation = if GetFFlagChatTranslationUIEnabledBubbleChatModule() then Message1.translation else nil,
			useTranslation = if GetFFlagChatTranslationUIEnabledBubbleChatModule() then Message1.useTranslation else nil,
			timestamp = Number or Message1.timestamp,
			bubbleChatMessageProperties = Message1.bubbleChatMessageProperties,
			presetId = if FFlagExpChatPresetChatEnabled then Message1.presetId else nil,
			textChatMessageInstance = if GetFFlagExpChatUseUpdatedMessageRenderedModule() then Message1.textChatMessageInstance else nil,
			isBorderless = IsBorderlessBubbleChatMessageModule1,
			borderlessText = if IsBorderlessBubbleChatMessageModule1 then GetBubbleChatDisplayTextModule(Message1) else nil,
			borderlessReceivedAtMillis = if IsBorderlessBubbleChatMessageModule1 then GetBubbleChatStartTimeMillisModule(Message1) else nil
		})
	end
	return { bubbles = Bubbles }
end

function BubbleChatList.init(p3, p4)
	-- upvalues: List (copy)
	p3.state = {}
	
	if (not p4.messages or #p4.messages == 0) and p4.onLastBubbleFadeOut then
		p4.onLastBubbleFadeOut()
	end
	function p3.onBubbleFadeOut(MessageId)
		-- upvalues: List (upval), p3 (copy)
		local FilterResult = List.filter(p3.state.bubbles, function(p5): boolean
			-- upvalues: MessageId (copy)
			return p5.messageId ~= MessageId
		end)
		
		if #FilterResult == 0 and p3.props.onLastBubbleFadeOut then
			p3.props.onLastBubbleFadeOut()
		else
			p3:setState({ bubbles = FilterResult })
		end
	end
end

function BubbleChatList.render(p3)
	-- upvalues: RoactModule (copy), GlobalFlagsModule (copy), IsBorderlessBubbleChatEnabledModule (copy), ApplyBubbleChatMessagePropertiesTextModule (copy), BorderlessBubbleChatModule (copy), ChatBubbleModule (copy), GetFFlagChatTranslationUIEnabledBubbleChatModule (copy), FFlagExpChatPresetChatEnabled (copy), GetFFlagExpChatUseUpdatedMessageRenderedModule (copy)
	local ChatSettings = p3.props.chatSettings
	local Elements = {
		Layout = RoactModule.createElement("UIListLayout", {
			SortOrder = Enum.SortOrder.LayoutOrder,
			HorizontalAlignment = Enum.HorizontalAlignment.Center,
			VerticalAlignment = Enum.VerticalAlignment.Bottom,
			Padding = UDim.new(0, ChatSettings.BubblesSpacing)
		}),
		CaretPadding = p3.props.chatSettings.TailVisible and (if GlobalFlagsModule.AvatarChatEnabled then p3.props.showCaret and RoactModule.createElement("UIPadding", { PaddingBottom = UDim.new(0, 8) }) else RoactModule.createElement("UIPadding", { PaddingBottom = UDim.new(0, 8) }))
	}
	
	for i, Bubble in ipairs(p3.state.bubbles) do
		local IsMostRecent = i == #p3.state.bubbles
		local RenderFirstInsert = IsMostRecent and p3.props.renderFirstInsert or nil
		local InsertSize = p3.props.insertSize
		local Text = Bubble.text
		local Translation = Bubble.translation
		
		if IsBorderlessBubbleChatEnabledModule() then
			Text, Translation = ApplyBubbleChatMessagePropertiesTextModule(Text, Translation, Bubble.bubbleChatMessageProperties)
		elseif Bubble.bubbleChatMessageProperties then
			local BubbleChatMessageProperties = Bubble.bubbleChatMessageProperties
			
			if BubbleChatMessageProperties:IsA("TextChatMessageProperties") then
				if BubbleChatMessageProperties.Text ~= "" then
					Text = BubbleChatMessageProperties.Text
				end
				if BubbleChatMessageProperties.Translation ~= "" then
					Translation = BubbleChatMessageProperties.Translation
				end
			end
		end
		if IsBorderlessBubbleChatEnabledModule() and Bubble.isBorderless then
			Elements["Bubble" .. Bubble.messageId] = RoactModule.createElement(BorderlessBubbleChatModule, {
				messageId = Bubble.messageId,
				text = Bubble.borderlessText or "",
				timestamp = Bubble.timestamp or 0,
				receivedAtMillis = Bubble.borderlessReceivedAtMillis,
				isDistant = p3.props.isDistant,
				distanceTransparency = p3.props.borderlessDistanceTransparency,
				fadingOut = Bubble.fadingOut,
				onFadeOut = p3.onBubbleFadeOut,
				chatSettings = ChatSettings,
				textChatMessageInstance = Bubble.textChatMessageInstance
			})
		else
			Elements["Bubble" .. Bubble.messageId] = RoactModule.createElement(ChatBubbleModule, {
				messageId = Bubble.messageId,
				text = Text or "",
				translation = if GetFFlagChatTranslationUIEnabledBubbleChatModule() then Translation else nil,
				useTranslation = if GetFFlagChatTranslationUIEnabledBubbleChatModule() then Bubble.useTranslation else nil,
				timestamp = Bubble.timestamp or 0,
				isMostRecent = IsMostRecent,
				theme = p3.props.theme,
				fadingOut = Bubble.fadingOut,
				onFadeOut = p3.onBubbleFadeOut,
				chatSettings = ChatSettings,
				renderInsert = RenderFirstInsert,
				insertSize = InsertSize,
				showCaret = p3.props.showCaret,
				clientSettings = p3.props.clientSettings,
				bubbleChatMessageProperties = Bubble.bubbleChatMessageProperties,
				presetId = if FFlagExpChatPresetChatEnabled then Bubble.presetId else nil,
				isTextChatServiceOn = p3.props.isTextChatServiceOn,
				textChatMessageInstance = if GetFFlagExpChatUseUpdatedMessageRenderedModule() then Bubble.textChatMessageInstance else nil
			})
		end
	end
	return RoactModule.createElement("Frame", {
		BackgroundTransparency = 1,
		Visible = p3.props.isVisible,
		Size = UDim2.fromScale(1, 1)
	}, Elements)
end

return BubbleChatList