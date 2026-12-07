local _ = require(script:FindFirstAncestor("ExpChat").Parent.ChatUIPrimitives.Typing)

return function(p1, TextChatMessage)
	local TextChannel = TextChatMessage.TextChannel
	
	if TextChannel ~= nil then
		local TextSource = TextChatMessage.TextSource
		p1.releaseTyper(TextChannel, if TextSource then TextSource.UserId else nil)
		
		return
	end
end