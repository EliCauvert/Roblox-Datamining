return function()
	local List = {}
	local List1 = {}
	
	return {
		RobloxEventReceived = {
			Connect = function(_, Value)
				-- upvalues: List (copy)
				table.insert(List, Value)
				
				return {
					Disconnect = function()
						-- upvalues: List (upval), Value (copy)
						local FoundIndex: number? = table.find(List, Value)
						
						if FoundIndex then
							table.remove(List, FoundIndex)
						end
					end
				}
			end
		},
		RobloxConnectionChanged = {
			Connect = function(_, Value)
				-- upvalues: List1 (copy)
				table.insert(List1, Value)
				
				return {
					Disconnect = function()
						-- upvalues: List1 (upval), Value (copy)
						local FoundIndex: number? = table.find(List1, Value)
						
						if FoundIndex then
							table.remove(List1, FoundIndex)
						end
					end
				}
			end
		},
		fireConnectionChanged = function(p1, p2, p3, p4)
			-- upvalues: List1 (copy)
			for _, value in table.clone(List1) do
				value(p1, p2, p3, p4)
			end
		end,
		connectionListenerCount = function(): number
			-- upvalues: List1 (copy)
			return #List1
		end,
		fire = function(Namespace, Detail, DetailType)
			-- upvalues: List (copy)
			for _, value in table.clone(List) do
				value({
					namespace = Namespace,
					detail = Detail,
					detailType = DetailType
				})
			end
		end,
		listenerCount = function(): number
			-- upvalues: List (copy)
			return #List
		end
	}
end