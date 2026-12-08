local PlusUpsellModule = {
	GrantChecks = 5,
	GrantCheckSeconds = 1,
	isSubscriber = function(p1)
		local PlusSubscription = p1.request("access-management/v1/feature-access?featureNames=IsRobloxPlusSubscribed&namespace=subscriptions/PlusSubscription")
		local ResponseBody = if typeof(PlusSubscription) == "table" then PlusSubscription.responseBody else nil
		local Features = if typeof(ResponseBody) == "table" then ResponseBody.features else nil
		
		return if typeof(Features) == "table" and typeof(Features[1]) == "table" then Features[1].access == "Granted" else nil
	end
}

function PlusUpsellModule.open(p1, p2, p3, p4)
	-- upvalues: PlusUpsellModule (copy)
	local Flag = false
	local Flag1 = false
	
	local function _(p5)
		-- upvalues: Flag (ref), p4 (copy)
		if not Flag then
			Flag = true
			p4.onClosed(p5)
		end
	end
	
	local _ = function()
		-- upvalues: Flag (ref), Flag1 (ref), p1 (copy), p3 (copy), p4 (copy)
		Flag = true
		
		if not Flag1 then
			Flag1 = true
			p1.count("subscribed", p3)
			p4.onSubscribed()
		end
	end
	
	local _ = function()
		-- upvalues: Flag1 (ref), p4 (copy)
		if not Flag1 and p4.onGrantChecksEnded then
			p4.onGrantChecksEnded()
		end
	end
	
	local _ = function()
		-- upvalues: p1 (copy), PlusUpsellModule (upval), Flag (ref), Flag1 (ref), p3 (copy), p4 (copy)
		p1.spawn(function()
			-- upvalues: PlusUpsellModule (upval), p1 (upval), Flag (upval), Flag1 (upval), p3 (upval), p4 (upval)
			if PlusUpsellModule.isSubscriber(p1) == true then
				Flag = true
				
				if not Flag1 then
					Flag1 = true
					p1.count("subscribed", p3)
					p4.onSubscribed()
					
					return
				end
			elseif not Flag1 and p4.onGrantChecksEnded then
				p4.onGrantChecksEnded()
			end
		end)
	end
	
	local Success, Result = pcall(p1.openUpsell, p2, function(p5)
		-- upvalues: Flag (ref), Flag1 (ref), p1 (copy), p3 (copy), p4 (copy), PlusUpsellModule (upval)
		if Flag then return end
		if p5 == "Succeeded" then
			Flag = true
			
			if not Flag1 then
				Flag1 = true
				p1.count("subscribed", p3)
				p4.onSubscribed()
				
				return
			end
		elseif p5 ~= "Dismissed" then
			if p5 == "Attempted" then
				if not Flag then
					Flag = true
					p4.onClosed(true)
				end
				p1.spawn(function()
					-- upvalues: PlusUpsellModule (upval), p1 (upval), Flag1 (upval), Flag (upval), p3 (upval), p4 (upval)
					for _ = 1, PlusUpsellModule.GrantChecks do
						p1.wait(PlusUpsellModule.GrantCheckSeconds)
						
						if Flag1 then return end
						if PlusUpsellModule.isSubscriber(p1) ~= true then
							continue
						end
						Flag = true
						
						if not Flag1 then
							Flag1 = true
							p1.count("subscribed", p3)
							p4.onSubscribed()
						end
						return
					end
					if not Flag1 and p4.onGrantChecksEnded then
						p4.onGrantChecksEnded()
					end
				end)
				
				return
			else
				p1.countUnexpected(p5)
				
				if not Flag then
					Flag = true
					p4.onClosed(true)
				end
				p1.spawn(function()
					-- upvalues: PlusUpsellModule (upval), p1 (upval), Flag (upval), Flag1 (upval), p3 (upval), p4 (upval)
					if PlusUpsellModule.isSubscriber(p1) == true then
						Flag = true
						
						if not Flag1 then
							Flag1 = true
							p1.count("subscribed", p3)
							p4.onSubscribed()
							
							return
						end
					elseif not Flag1 and p4.onGrantChecksEnded then
						p4.onGrantChecksEnded()
					end
				end)
			end
		elseif not Flag then
			Flag = true
			p4.onClosed(false)
			
			return
		end
	end)
	
	if Success then
		return function()
			-- upvalues: Flag (ref), Result (copy), p1 (copy), PlusUpsellModule (upval), Flag1 (ref), p3 (copy), p4 (copy)
			if not Flag then
				Flag = true
				Result()
				p1.spawn(function()
					-- upvalues: PlusUpsellModule (upval), p1 (upval), Flag (upval), Flag1 (upval), p3 (upval), p4 (upval)
					if PlusUpsellModule.isSubscriber(p1) == true then
						Flag = true
						
						if not Flag1 then
							Flag1 = true
							p1.count("subscribed", p3)
							p4.onSubscribed()
							
							return
						end
					elseif not Flag1 and p4.onGrantChecksEnded then
						p4.onGrantChecksEnded()
					end
				end)
				
				return
			end
		end
	else
		p1.countUnexpected("open_failed")
		
		return nil
	end
end

return PlusUpsellModule