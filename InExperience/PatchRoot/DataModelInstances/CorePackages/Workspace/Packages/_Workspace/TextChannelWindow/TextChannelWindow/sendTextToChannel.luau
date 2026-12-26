-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local TextChannelWindow = script:FindFirstAncestor("TextChannelWindow")
local Parent = TextChannelWindow.Parent
local TextChannelWindowAnalyticsModule = require(TextChannelWindow.TextChannelWindowAnalytics)
local LoggerModule = require(TextChannelWindow.Logger)
local GetFFlagExpChatProtectedChatInternalAPIsFunction = require(Parent.SharedFlags).getFFlagExpChatProtectedChatInternalAPIs

return function(TextChannel, Message)
	-- upvalues: GetFFlagExpChatProtectedChatInternalAPIsFunction (copy), LoggerModule (copy), TextChannelWindowAnalyticsModule (copy)
	local Success, Result = pcall(function()
		-- upvalues: GetFFlagExpChatProtectedChatInternalAPIsFunction (upval), TextChannel (copy), Message (copy)
		if GetFFlagExpChatProtectedChatInternalAPIsFunction() then
			TextChannel:SendInternalAsync(Message)
		else
			TextChannel:SendAsync(Message)
		end
	end)
	
	if not Success then
		LoggerModule:warning("SendAsync failed: {}", Result)
	end
	TextChannelWindowAnalyticsModule.emit(TextChannelWindowAnalyticsModule.Counters.Send, {
		has_target = true,
		result = if Success then "success" else "failure",
		target_text_channel_category = TextChannelWindowAnalyticsModule.getChannelCategory(TextChannel.Name)
	})
	
	return Success
end