return function()
	local List = {}
	local Available = true
	local config = {
		NetworkStatus = Enum.NetworkStatus.Connected,
		IsNetworkStateAvailable = function(_)
			-- upvalues: Available (ref)
			return Available
		end,
		GetPropertyChangedSignal = function(_, _)
			-- upvalues: List (copy)
			return {
				Connect = function(_, Value)
					-- upvalues: List (upval)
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
			}
		end
	}
	
	function config.setNetworkStatus(NetworkStatus)
		-- upvalues: config (copy), List (copy)
		config.NetworkStatus = NetworkStatus
		
		for _, value in table.clone(List) do
			value()
		end
	end
	
	function config.setAvailable(Value)
		-- upvalues: Available (ref)
		Available = Value
	end
	
	function config.listenerCount(): number
		-- upvalues: List (copy)
		return #List
	end
	
	return config
end