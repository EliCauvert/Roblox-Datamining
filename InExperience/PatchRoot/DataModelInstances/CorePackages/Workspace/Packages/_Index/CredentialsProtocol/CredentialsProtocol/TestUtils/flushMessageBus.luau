local MessageBus = require(script:FindFirstAncestor("CredentialsProtocol").Parent.MessageBus).MessageBus
local config = {
	mid = MessageBus.getMessageId("CredentialsProtocolTest", "flush"),
	validateParams = function(): boolean
		return true
	end
}

return function()
	-- upvalues: MessageBus (copy), config (copy)
	local BindableEvent = Instance.new("BindableEvent")
	local NewResult = MessageBus.Subscriber.new()
	NewResult:subscribe(config, function()
		-- upvalues: BindableEvent (copy)
		BindableEvent:Fire()
	end, false)
	MessageBus.publish(config, {})
	BindableEvent.Event:Wait()
	NewResult:unsubscribeFromAllMessages()
	BindableEvent:Destroy()
end