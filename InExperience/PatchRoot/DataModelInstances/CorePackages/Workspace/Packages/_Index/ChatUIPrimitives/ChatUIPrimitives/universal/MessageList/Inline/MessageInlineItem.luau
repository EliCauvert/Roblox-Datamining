-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 4.9ms ]]

local ChatUIPrimitives = script:FindFirstAncestor("ChatUIPrimitives")
local Parent = ChatUIPrimitives.Parent
local ReactModule = require(Parent.React)
local FoundationModule = require(Parent.Foundation)
local _ = require(Parent.Signals)
local SignalsReactModule = require(Parent.SignalsReact)
local CreateNextOrderFunction = require(Parent.ReactUtils).createNextOrder
local _ = require(script.Parent.Parent.groupMessages)
local IdentityInlineModule = require(script.Parent.Parent.Parent.Identity.IdentityInline)
local FormatIdentityInlinePrefixModule = require(script.Parent.Parent.Parent.Identity.formatIdentityInlinePrefix)
local GetBadgeTextStyleModule = require(script.Parent.Parent.Parent.Identity.getBadgeTextStyle)
local FFlagExpChatTextChannelWindowPlayerRoles = require(Parent.SharedFlags).FFlagExpChatTextChannelWindowPlayerRoles
local InlineAvatarsContextModule = require(script.Parent.Parent.InlineAvatarsContext)
local MessageInlineItemMetricsModule = require(script.Parent.MessageInlineItemMetrics)
local _ = require(script.Parent.Parent.Parent.Types)
local ReplyQuoteModule = require(script.Parent.Parent.Reply.ReplyQuote)
local FFlagExpChatMessageListInlineMetricsModule = require(ChatUIPrimitives.Flags.FFlagExpChatMessageListInlineMetrics)
local UseMessageInlineViewModelModule = require(script.Parent.useMessageInlineViewModel)
local UseFinishMessageRenderIntervalsModule = require(script.Parent.Parent.useFinishMessageRenderIntervals)
local FinishMessageRenderIntervalsModule = require(script.Parent.Parent.FinishMessageRenderIntervals)
local MessageRenderedContextModule = require(script.Parent.Parent.MessageRenderedContext)
local FFlagExpChatMessageListScrollParityModule = require(ChatUIPrimitives.Flags.FFlagExpChatMessageListScrollParity)
local FFlagExpChatMessageListFinishIntervalsModule = require(ChatUIPrimitives.Flags.FFlagExpChatMessageListFinishIntervals)
local WithMessageContentModule = require(script.Parent.Parent.Parent.ContentKinds.withMessageContent)
local Set = { plainText = true, preset = true, emoji = true }
local Data = {
	plainText = WithMessageContentModule(require(script.Parent.Parent.Parent.ContentKinds.PlainText.PlainTextInline), require(script.Parent.Parent.Parent.ContentKinds.PlainText.PlainTextContentModel).getDetail),
	preset = WithMessageContentModule(require(script.Parent.Parent.Parent.ContentKinds.Preset.PresetInline), require(script.Parent.Parent.Parent.ContentKinds.Preset.PresetContentModel).getDetail),
	emoji = WithMessageContentModule(require(script.Parent.Parent.Parent.ContentKinds.Emoji.EmojiInline), require(script.Parent.Parent.Parent.ContentKinds.Emoji.EmojiContentModel).getDetail)
}

return function(p1)
	-- upvalues: UseMessageInlineViewModelModule (copy), FFlagExpChatMessageListFinishIntervalsModule (copy), ReactModule (copy), MessageRenderedContextModule (copy), FFlagExpChatMessageListScrollParityModule (copy), UseFinishMessageRenderIntervalsModule (copy), CreateNextOrderFunction (copy), FFlagExpChatMessageListInlineMetricsModule (copy), FoundationModule (copy), InlineAvatarsContextModule (copy), Set (copy), MessageInlineItemMetricsModule (copy), FFlagExpChatTextChannelWindowPlayerRoles (copy), GetBadgeTextStyleModule (copy), FormatIdentityInlinePrefixModule (copy), SignalsReactModule (copy), Data (copy), IdentityInlineModule (copy), ReplyQuoteModule (copy), FinishMessageRenderIntervalsModule (copy)
	local UseMessageInlineViewModelModuleResult = UseMessageInlineViewModelModule(p1.itemSignal)
	local UseContextResult = if FFlagExpChatMessageListFinishIntervalsModule then ReactModule.useContext(MessageRenderedContextModule) else nil
	
	if FFlagExpChatMessageListScrollParityModule and not FFlagExpChatMessageListFinishIntervalsModule then
		UseFinishMessageRenderIntervalsModule(p1.itemSignal)
	end
	local NextOrder = CreateNextOrderFunction()
	local ShowAvatar = nil
	local Enabled = false
	local YOffset = 0
	local UseMemoResult = nil
	local UseMemoResult1 = nil
	
	if FFlagExpChatMessageListInlineMetricsModule then
		local UseTokensResult = FoundationModule.Hooks.useTokens()
		local UseContextResult1 = ReactModule.useContext(InlineAvatarsContextModule)
		ShowAvatar = UseContextResult1
		local Content = UseMessageInlineViewModelModuleResult.contents[1]
		Enabled = UseMessageInlineViewModelModuleResult.hasIdentity and (Content ~= nil and Set[Content.kind] == true)
		local Enabled1: boolean = Enabled
		local Size500 = UseTokensResult.Size.Size_500
		YOffset = (MessageInlineItemMetricsModule.MIN_HEIGHT - Size500) / 2 + (if Content == nil or Content.kind ~= "emoji" then 0 else math.max(0, UseTokensResult.Typography.HeadingSmall.FontSize - UseTokensResult.Typography.BodyLarge.FontSize))
		local GetIdentityFunction = UseMessageInlineViewModelModuleResult.getIdentity
		local UseMemoResult2 = if FFlagExpChatTextChannelWindowPlayerRoles then ReactModule.useMemo(function()
			-- upvalues: UseTokensResult (copy), GetBadgeTextStyleModule (upval)
			return {
				fontSize = UseTokensResult.Typography.CaptionMedium.FontSize,
				getTextColor = function(p2)
					-- upvalues: GetBadgeTextStyleModule (upval), UseTokensResult (upval)
					local _Color3 = GetBadgeTextStyleModule(p2, UseTokensResult).Color3
					
					return if _Color3 == nil then p2 else _Color3
				end
			}
		end, { UseTokensResult }) else nil
		UseMemoResult = ReactModule.useMemo(function()
			-- upvalues: Enabled1 (copy), UseContextResult1 (copy), Size500 (copy), FormatIdentityInlinePrefixModule (upval), GetIdentityFunction (copy), UseMemoResult2 (copy)
			if Enabled1 then
				local Size = if UseContextResult1 then Size500 else nil
				
				return function(p2)
					-- upvalues: FormatIdentityInlinePrefixModule (upval), GetIdentityFunction (upval), Size (copy), UseMemoResult2 (upval)
					return FormatIdentityInlinePrefixModule(GetIdentityFunction(p2), Size, UseMemoResult2)
				end
			else
				return nil
			end
		end, {
			Enabled1,
			UseContextResult1,
			Size500,
			GetIdentityFunction,
			UseMemoResult2
		})
		local UseSignalBindingResult = SignalsReactModule.useSignalBinding(GetIdentityFunction)
		UseMemoResult1 = ReactModule.useMemo(function()
			-- upvalues: UseSignalBindingResult (copy)
			return UseSignalBindingResult:map(function(p2)
				return if p2 and p2.avatarContent then p2.avatarContent else ""
			end)
		end, { UseSignalBindingResult })
	end
	local Elements = {}
	
	for LayoutOrder, Content in UseMessageInlineViewModelModuleResult.contents do
		local Entry = Data[Content.kind]
		
		if Entry then
			Elements["content" .. LayoutOrder] = ReactModule.createElement(Entry, {
				getContent = Content.getContent,
				getMessageId = UseMessageInlineViewModelModuleResult.getMessageId,
				LayoutOrder = LayoutOrder,
				getLeadingText = if LayoutOrder == 1 then UseMemoResult else nil
			})
		end
	end
	local T = {}
	
	if FFlagExpChatMessageListInlineMetricsModule and Enabled then
		T.Message = ReactModule.createElement(FoundationModule.View, { tag = "col size-full-0 auto-y" }, Elements)
		
		if ShowAvatar then
			T.Avatar = ReactModule.createElement(FoundationModule.Image, {
				tag = "size-500-500 stroke-standard stroke-default radius-circle",
				testId = "identity-inline-avatar",
				ZIndex = 2,
				Image = UseMemoResult1,
				Position = UDim2.fromOffset(0, YOffset)
			})
		end
	else
		if UseMessageInlineViewModelModuleResult.hasIdentity then
			T.Identity = ReactModule.createElement(IdentityInlineModule, {
				getIdentity = UseMessageInlineViewModelModuleResult.getIdentity,
				showAvatar = ShowAvatar,
				LayoutOrder = NextOrder()
			})
		end
		T.Message = ReactModule.createElement(FoundationModule.View, {
			tag = "col grow size-0 auto-y",
			LayoutOrder = NextOrder()
		}, Elements)
	end
	return ReactModule.createElement(FoundationModule.View, { tag = "col size-full-0 auto-y" }, {
		Reply = if UseMessageInlineViewModelModuleResult.replyText == nil then nil else ReactModule.createElement(ReplyQuoteModule.Inline, {
			LayoutOrder = 1,
			text = UseMessageInlineViewModelModuleResult.replyText
		}),
		Row = ReactModule.createElement(FoundationModule.View, {
			LayoutOrder = 2,
			tag = {
				["size-full-0 auto-y"] = true,
				["row align-x-left gap-xsmall"] = not (FFlagExpChatMessageListInlineMetricsModule and Enabled)
			}
		}, T),
		Finish = if FFlagExpChatMessageListFinishIntervalsModule and (FFlagExpChatMessageListScrollParityModule or UseContextResult ~= nil) then ReactModule.createElement(FinishMessageRenderIntervalsModule, { itemSignal = p1.itemSignal }) else nil
	})
end