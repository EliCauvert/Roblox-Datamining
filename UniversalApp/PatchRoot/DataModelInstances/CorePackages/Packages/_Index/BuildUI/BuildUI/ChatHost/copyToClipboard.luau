local function _(ServiceName)
	local Success, Result = pcall(function()
		-- upvalues: ServiceName (copy)
		return game:GetService(ServiceName)
	end)
	
	return if Success then Result else nil
end

return function(Text, p1)
	if Text == "" then
		return false
	end
	local Result1 = nil
	if p1 == nil or p1.studioService == nil then
		local ServiceName = "StudioService"
		local Success, Result = pcall(function()
			-- upvalues: ServiceName (copy)
			return game:GetService(ServiceName)
		end)
		Result1 = if Success then Result else nil
	else
		Result1 = p1.studioService
	end
	if Result1 ~= nil and pcall(function()
		-- upvalues: Result1 (copy), Text (copy)
		Result1:CopyToClipboard(Text)
	end) then
		return true
	end
	local Result3 = nil
	if p1 == nil or p1.messageBusService == nil then
		local ServiceName1 = "MessageBusService"
		local Success1, Result2 = pcall(function()
			-- upvalues: ServiceName1 (copy)
			return game:GetService(ServiceName1)
		end)
		Result3 = if Success1 then Result2 else nil
	else
		Result3 = p1.messageBusService
	end
	return Result3 ~= nil and pcall(function()
		-- upvalues: Result3 (copy), Text (copy), p1 (copy)
		local ExternalContentSharingMessageId = Result3:GetMessageId("ExternalContentSharing", "setClipboardText")
		local config = { text = Text }
		
		if p1 ~= nil and p1.context ~= nil then
			config.context = p1.context
		end
		Result3:Publish(ExternalContentSharingMessageId, config)
	end)
end