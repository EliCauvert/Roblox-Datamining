-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local MessageBus = require(script:FindFirstAncestor("CredentialsProtocol").Parent.MessageBus).MessageBus
local Data = {
	mid = MessageBus.getMessageId("CredentialsProtocolTest", "flush"),
	validateParams = function(): boolean
		return true
	end
}

return function()
	-- upvalues: MessageBus (copy), Data (copy)
	local BindableEvent = Instance.new("BindableEvent")
	local NewResult = MessageBus.Subscriber.new()
	NewResult:subscribe(Data, function()
		-- upvalues: BindableEvent (copy)
		BindableEvent:Fire()
	end, false)
	MessageBus.publish(Data, {})
	BindableEvent.Event:Wait()
	NewResult:unsubscribeFromAllMessages()
	BindableEvent:Destroy()
end