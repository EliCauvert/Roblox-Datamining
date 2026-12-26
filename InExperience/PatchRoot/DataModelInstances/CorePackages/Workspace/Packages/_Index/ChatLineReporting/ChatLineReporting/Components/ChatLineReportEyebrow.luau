-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.2ms ]]

local ChatLineReporting = script:FindFirstAncestor("ChatLineReporting")
local Parent = ChatLineReporting.Parent
local ConstantsModule = require(ChatLineReporting.Common.Constants)
local ReactModule = require(Parent.React)
local FoundationModule = require(Parent.Foundation)
local View = FoundationModule.View
local InputLabel = FoundationModule.InputLabel
local InputLabelSize = FoundationModule.Enums.InputLabelSize
local FFlagEnableGlobalChatAbuseReporting = require(Parent.SharedFlags).FFlagEnableGlobalChatAbuseReporting

local function getEyebrowText(Text: string, p1) --[[ Line: 20 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: ConstantsModule (copy)
	return if string.match(Text, ConstantsModule.ChannelTypes.Whisper) then p1.localizedText.ChatEyebrowSentPrivately else p1.localizedText.ChatEyebrowSentInAnotherChat
end

return function(p1)
	-- upvalues: FFlagEnableGlobalChatAbuseReporting (copy), ConstantsModule (copy), ReactModule (copy), View (copy), InputLabel (copy), InputLabelSize (copy), getEyebrowText (copy)
	return if FFlagEnableGlobalChatAbuseReporting and not p1.message.textChannel or p1.message.textChannel.Name == ConstantsModule.ChannelTypes.General then nil else ReactModule.createElement(View, {
		tag = "auto-xy bg-shift-200 padding-left-xsmall padding-right-xsmall radius-small",
		LayoutOrder = 1
	}, {
		eyebrowLabel = ReactModule.createElement(InputLabel, {
			RichText = true,
			Text = getEyebrowText(p1.message.textChannel.Name, p1),
			size = InputLabelSize.Small
		})
	})
end