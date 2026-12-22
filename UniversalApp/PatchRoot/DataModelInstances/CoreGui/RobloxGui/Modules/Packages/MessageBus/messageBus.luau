local _ = script:FindFirstAncestor("MessageBus").Parent

return {
	getMessageId = function(DomainName, MessageName)
		return game:GetService("MessageBusService"):GetMessageId(DomainName, MessageName)
	end,
	publish = function(Mid, p1)
		game:GetService("MessageBusService"):Publish(Mid, p1)
	end,
	subscribe = function(Mid, Callback, p1)
		local SubscribeResult = game:GetService("MessageBusService"):Subscribe(Mid, Callback, p1 ~= nil and p1.isOnce == true, p1 ~= nil and p1.isSticky == true)
		
		return function()
			-- upvalues: SubscribeResult (copy)
			SubscribeResult:Disconnect()
		end
	end,
	call = function(Key, Input)
		return game:GetService("MessageBusService"):Call(Key, Input)
	end
}