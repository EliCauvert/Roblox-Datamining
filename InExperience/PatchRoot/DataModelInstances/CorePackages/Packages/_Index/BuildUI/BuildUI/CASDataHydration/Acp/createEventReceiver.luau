local HttpService = game:GetService("HttpService")

return function(NotificationService)
	-- upvalues: HttpService (copy)
	local t = {}
	local Count = 0
	
	local function fire(Namespace, ...)
		-- upvalues: t (copy)
		local Entry = t[Namespace]
		
		if Entry == nil then return end
		for _, value in table.clone(Entry) do
			task.spawn(value, ...)
		end
	end
	
	NotificationService.RobloxEventReceived:Connect(function(EventData)
		-- upvalues: t (copy), HttpService (upval), fire (copy)
		if t[EventData.namespace] == nil then return end
		local Detail = {}
		
		if EventData.detail and EventData.detail ~= "" then
			local Success, Result = pcall(function()
				-- upvalues: HttpService (upval), EventData (copy)
				return HttpService:JSONDecode(EventData.detail)
			end)
			Detail = if Success then Result else EventData.detail
		end
		fire(EventData.namespace, Detail, EventData.detailType)
	end)
	NotificationService.RobloxConnectionChanged:Connect(function(ConnectionName, ConnectionState, SequenceNumber, NamespaceSequenceNumbers)
		-- upvalues: t (copy), HttpService (upval), fire (copy)
		if t[ConnectionName] == nil then return end
		local v1 = nil
		
		if NamespaceSequenceNumbers then
			local Success, Result = pcall(function()
				-- upvalues: HttpService (upval), NamespaceSequenceNumbers (copy)
				return HttpService:JSONDecode(NamespaceSequenceNumbers)
			end)
			v1 = if Success then Result else {}
		end
		fire(ConnectionName, ConnectionState, SequenceNumber, v1)
	end)
	
	return {
		observeEvent = function(_, Key, Callback)
			-- upvalues: t (copy), Count (ref)
			assert(type(Key) == "string", "Expected namespace to be a string")
			assert(type(Callback) == "function", "Expected callback to be a function")
			local Entry = t[Key]
			
			if Entry == nil then
				Entry = {}
				t[Key] = Entry
			end
			Count += 1
			local Count1: number = Count
			Entry[Count1] = Callback
			
			return {
				Disconnect = function()
					-- upvalues: Entry (ref), Count1 (copy)
					Entry[Count1] = nil
				end
			}
		end
	}
end