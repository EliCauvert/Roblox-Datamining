local GetOpenChannelNameModule = require(script:FindFirstAncestor("ExpChat").getOpenChannelName)

return function(p1)
	-- upvalues: GetOpenChannelNameModule (copy)
	local OpenChannelNameModule = GetOpenChannelNameModule(p1)
	local TextChannels = p1.TextChannels
	
	if OpenChannelNameModule == nil or TextChannels == nil then
		return nil
	else
		local TargetTextChannel = TextChannels.targetTextChannel
		
		return if TargetTextChannel and TargetTextChannel.Name == OpenChannelNameModule then TargetTextChannel else TextChannels.allTextChannels[OpenChannelNameModule]
	end
end