-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.8ms ]]

local CorePackages = game:GetService("CorePackages")
local CryoModule = require(CorePackages.Packages.Cryo)
local RoactModule = require(CorePackages.Packages.Roact)
local RoactRoduxModule = require(CorePackages.Packages.RoactRodux)
local TModule = require(CorePackages.Packages.t)
local ChatBubbleModule = require(script.Parent.ChatBubble)
local _ = game:GetService("CoreGui"):WaitForChild("RobloxGui")
local BubbleChatList = RoactModule.Component:extend("BubbleChatList")
BubbleChatList.validateProps = TModule.strictInterface({
	userId = TModule.string,
	isVisible = TModule.optional(TModule.boolean),
	theme = TModule.optional(TModule.string),
	onLastBubbleFadeOut = TModule.optional(TModule.callback),
	chatSettings = require(script.Parent.Parent.Types).IChatSettings,
	renderFirstInsert = TModule.optional(TModule.callback),
	insertSize = TModule.optional(TModule.Vector2),
	messageIds = TModule.array(TModule.string)
})
BubbleChatList.defaultProps = { theme = "Light" }

function BubbleChatList.getDerivedStateFromProps(p1, p2)
	-- upvalues: CryoModule (copy)
	local Bubbles = {}
	
	if p2.bubbles then
		for _, Bubble in ipairs(p2.bubbles) do
			if not CryoModule.List.find(p1.messageIds, Bubble.messageId) then
				table.insert(Bubbles, { fadingOut = true, messageId = Bubble.messageId })
			end
		end
	end
	for _, MessageId in ipairs(p1.messageIds) do
		table.insert(Bubbles, { fadingOut = false, messageId = MessageId })
	end
	return { bubbles = Bubbles }
end

function BubbleChatList.init(p3, p4)
	-- upvalues: CryoModule (copy)
	if (not p4.messageIds or #p4.messageIds == 0) and p4.onLastBubbleFadeOut then
		p4.onLastBubbleFadeOut()
	end
	function p3.onBubbleFadeOut(MessageId)
		-- upvalues: CryoModule (upval), p3 (copy)
		local FilterResult = CryoModule.List.filter(p3.state.bubbles, function(p5): boolean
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
	-- upvalues: RoactModule (copy), ChatBubbleModule (copy)
	local ChatSettings = p3.props.chatSettings
	local Data = {
		Layout = RoactModule.createElement("UIListLayout", {
			SortOrder = Enum.SortOrder.LayoutOrder,
			HorizontalAlignment = Enum.HorizontalAlignment.Center,
			VerticalAlignment = Enum.VerticalAlignment.Bottom,
			Padding = UDim.new(0, ChatSettings.BubblesSpacing)
		}),
		CaretPadding = ChatSettings.TailVisible and (p3.props.showCarat and RoactModule.createElement("UIPadding", { PaddingBottom = UDim.new(0, 8) }))
	}
	
	for i, Bubble in ipairs(p3.state.bubbles) do
		local IsMostRecent = i == #p3.state.bubbles
		Data["Bubble" .. Bubble.messageId] = RoactModule.createElement(ChatBubbleModule, {
			messageId = Bubble.messageId,
			isMostRecent = IsMostRecent,
			theme = p3.props.theme,
			fadingOut = Bubble.fadingOut,
			onFadeOut = p3.onBubbleFadeOut,
			chatSettings = ChatSettings,
			renderInsert = IsMostRecent and p3.props.renderFirstInsert or nil,
			insertSize = p3.props.insertSize,
			showCarat = p3.props.showCarat
		})
	end
	return RoactModule.createElement("Frame", {
		BackgroundTransparency = 1,
		Visible = p3.props.isVisible,
		Size = UDim2.fromScale(1, 1)
	}, Data)
end

return RoactRoduxModule.connect(function(p4, p5)
	return { messageIds = p4.userMessages[p5.userId] or {} }
end)(BubbleChatList)