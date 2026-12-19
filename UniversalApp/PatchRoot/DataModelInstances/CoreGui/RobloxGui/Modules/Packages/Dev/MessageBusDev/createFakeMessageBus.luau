local Parent = script:FindFirstAncestor("MessageBusDev").Parent.Parent
local EncodeJsonModule = require(Parent.HttpClient.encodeJson)
local TryJsonDecodeFunction = require(Parent.HttpClient.codecs).tryJsonDecode

return function()
	-- upvalues: EncodeJsonModule (copy), TryJsonDecodeFunction (copy)
	local t = {}
	local t1 = {}
	local List = {}
	local Published = {}
	
	local function _(Key, Subscriber, Encoded)
		-- upvalues: t1 (copy), List (copy)
		t1[Key] = nil
		table.insert(List, { subscriber = Subscriber, encoded = Encoded })
		
		if Subscriber.isOnce then
			Subscriber.isConnected = false
		end
	end
	
	return {
		published = Published,
		GetMessageId = function(_, p1, p2): string
			return `{p1}.{p2}`
		end,
		Publish = function(_, Key, Payload)
			-- upvalues: Published (copy), EncodeJsonModule (upval), t1 (copy), t (copy), List (copy)
			table.insert(Published, { mid = Key, payload = Payload })
			local EncodeJsonModuleResult = EncodeJsonModule(Payload)
			t1[Key] = EncodeJsonModuleResult
			local CloneFunction = table.clone
			local Entry = t[Key] or {}
			for _, Subscriber in CloneFunction(Entry) do
				if Subscriber.isConnected then
					t1[Key] = nil
					table.insert(List, {
						subscriber = Subscriber,
						encoded = EncodeJsonModuleResult
					})
					
					if Subscriber.isOnce then
						Subscriber.isConnected = false
					end
				end
			end
		end,
		Subscribe = function(_, Key, Callback, IsOnce, p1)
			-- upvalues: t (copy), t1 (copy), List (copy)
			local Subscriber = { isConnected = true, callback = Callback, isOnce = IsOnce }
			local Entry = t[Key] or {}
			t[Key] = Entry
			table.insert(Entry, Subscriber)
			local Entry1 = t1[Key]
			
			if p1 and Entry1 ~= nil then
				t1[Key] = nil
				table.insert(List, { subscriber = Subscriber, encoded = Entry1 })
				
				if Subscriber.isOnce then
					Subscriber.isConnected = false
				end
			end
			return {
				Disconnect = function(_)
					-- upvalues: Subscriber (copy), Entry (copy)
					Subscriber.isConnected = false
					local FoundIndex: number? = table.find(Entry, Subscriber)
					
					if FoundIndex then
						table.remove(Entry, FoundIndex)
					end
				end
			}
		end,
		publishedTo = function(Mid)
			-- upvalues: Published (copy)
			local List = {}
			
			for _, value in Published do
				if value.mid == Mid then
					table.insert(List, value.payload)
				end
			end
			return List
		end,
		flush = function()
			-- upvalues: List (copy), TryJsonDecodeFunction (upval)
			while #List > 0 do
				local Copy = table.clone(List)
				table.clear(List)
				
				for _, value in Copy do
					value.subscriber.callback(TryJsonDecodeFunction(value.encoded))
				end
			end
		end
	}
end