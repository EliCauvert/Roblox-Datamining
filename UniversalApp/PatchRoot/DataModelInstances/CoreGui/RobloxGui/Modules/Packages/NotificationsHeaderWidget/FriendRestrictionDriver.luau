local FriendRestriction = require(script:FindFirstAncestor("NotificationsHeaderWidget").Parent.Host.createLogger)("FriendRestriction")

local function findService()
	-- upvalues: FriendRestriction (copy)
	local Success, Result = pcall(game.GetService, game, "ThirdPartyUserService")
	
	if Success then
		return Result
	else
		FriendRestriction.warning("ThirdPartyUserService lookup failed", { error = tostring(Result) })
		
		return nil
	end
end

local function isRestricted()
	-- upvalues: findService (copy), FriendRestriction (copy)
	local Service = findService()
	
	if Service == nil then
		return false
	end
	local Success, Result = pcall(function(): boolean
		-- upvalues: Service (copy)
		return Service:IsChatRestrictionSupported() and Service.FriendCommunicationRestrictionStatus.Name ~= "NotRestricted"
	end)
	
	if Success then
		return Result
	else
		FriendRestriction.warning("ThirdPartyUserService status read failed", { error = tostring(Result) })
		
		return false
	end
end

return function(p1)
	-- upvalues: isRestricted (copy), findService (copy), FriendRestriction (copy)
	local Store = p1.store
	
	return {
		start = function()
			-- upvalues: Store (copy), isRestricted (upval), findService (upval), FriendRestriction (upval)
			Store.setRestricted((isRestricted()))
			local Service = findService()
			
			if Service == nil then
				return function() end
			end
			local Success, Result = pcall(function()
				-- upvalues: Service (copy), Store (upval), isRestricted (upval)
				return Service:GetPropertyChangedSignal("FriendCommunicationRestrictionStatus"):Connect(function()
					-- upvalues: Store (upval), isRestricted (upval)
					Store.setRestricted((isRestricted()))
				end)
			end)
			
			if Success then
				return function()
					-- upvalues: Result (copy)
					Result:Disconnect()
				end
			else
				FriendRestriction.warning("ThirdPartyUserService subscribe failed", { error = tostring(Result) })
				
				return function() end
			end
		end
	}
end