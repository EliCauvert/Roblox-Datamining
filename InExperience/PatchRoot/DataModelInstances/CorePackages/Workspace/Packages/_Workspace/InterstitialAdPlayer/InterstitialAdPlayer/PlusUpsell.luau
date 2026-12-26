-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.1ms ]]

local Module = {
	GrantChecks = 5,
	GrantCheckSeconds = 1,
	isSubscriber = function(p1)
		local PlusSubscription = p1.request("access-management/v1/feature-access?featureNames=IsRobloxPlusSubscribed&namespace=subscriptions/PlusSubscription")
		local ResponseBody = if typeof(PlusSubscription) == "table" then PlusSubscription.responseBody else nil
		local Features = if typeof(ResponseBody) == "table" then ResponseBody.features else nil
		
		return if typeof(Features) == "table" and typeof(Features[1]) == "table" then Features[1].access == "Granted" else nil
	end
}

function Module.open(p1, p2, p3, p4)
	-- upvalues: Module (copy)
	local Flag = false
	local Flag1 = false
	
	local function closed(Enabled) --[[ Line: 71 | Recovered 2 calls inlined by the compiler ]]
		-- upvalues: Flag (ref), p4 (copy)
		if not Flag then
			Flag = true
			p4.onClosed(Enabled)
		end
	end
	
	local function granted() --[[ Line: 77 | Recovered 1 call inlined by the compiler ]]
		-- upvalues: Flag (ref), Flag1 (ref), p1 (copy), p3 (copy), p4 (copy)
		Flag = true
		
		if not Flag1 then
			Flag1 = true
			p1.count("subscribed", p3)
			p4.onSubscribed()
		end
	end
	
	local function grantChecksEnded() --[[ Line: 86 | Recovered 2 calls inlined by the compiler ]]
		-- upvalues: Flag1 (ref), p4 (copy)
		if not Flag1 and p4.onGrantChecksEnded then
			p4.onGrantChecksEnded()
		end
	end
	
	local function askOnce()
		-- upvalues: p1 (copy), Module (upval), Flag (ref), Flag1 (ref), p3 (copy), p4 (copy), grantChecksEnded (copy)
		p1.spawn(function()
			-- upvalues: Module (upval), p1 (upval), Flag (upval), Flag1 (upval), p3 (upval), p4 (upval), grantChecksEnded (upval)
			if Module.isSubscriber(p1) == true then
				Flag = true
				
				if not Flag1 then
					Flag1 = true
					p1.count("subscribed", p3)
					p4.onSubscribed()
				end
			else
				grantChecksEnded()
			end
		end)
	end
	
	local Success, Result = pcall(p1.openUpsell, p2, function(p5)
		-- upvalues: Flag (ref), Flag1 (ref), p1 (copy), p3 (copy), p4 (copy), Module (upval), closed (copy), granted (copy), grantChecksEnded (copy)
		if Flag then return end
		if p5 == "Succeeded" then
			Flag = true
			
			if not Flag1 then
				Flag1 = true
				p1.count("subscribed", p3)
				p4.onSubscribed()
			end
		elseif p5 ~= "Dismissed" then
			if p5 == "Attempted" then
				closed(true)
				p1.spawn(function()
					-- upvalues: Module (upval), p1 (upval), Flag1 (upval), Flag (upval), p3 (upval), p4 (upval), granted (upval), grantChecksEnded (upval)
					for _ = 1, Module.GrantChecks do
						p1.wait(Module.GrantCheckSeconds)
						
						if Flag1 then return end
						if Module.isSubscriber(p1) ~= true then
							continue
						end
						granted()
						return
					end
					grantChecksEnded()
				end)
			else
				p1.countUnexpected(p5)
				closed(true)
				p1.spawn(function()
					-- upvalues: Module (upval), p1 (upval), Flag (upval), Flag1 (upval), p3 (upval), p4 (upval)
					if Module.isSubscriber(p1) == true then
						Flag = true
						
						if not Flag1 then
							Flag1 = true
							p1.count("subscribed", p3)
							p4.onSubscribed()
						end
					else
						grantChecksEnded()
					end
				end)
			end
		elseif not Flag then
			Flag = true
			p4.onClosed(false)
		end
	end)
	
	if Success then
		return function()
			-- upvalues: Flag (ref), Result (copy), p1 (copy), Module (upval), Flag1 (ref), p3 (copy), p4 (copy)
			if not Flag then
				Flag = true
				Result()
				p1.spawn(function()
					-- upvalues: Module (upval), p1 (upval), Flag (upval), Flag1 (upval), p3 (upval), p4 (upval)
					if Module.isSubscriber(p1) == true then
						Flag = true
						
						if not Flag1 then
							Flag1 = true
							p1.count("subscribed", p3)
							p4.onSubscribed()
						end
					else
						grantChecksEnded()
					end
				end)
			end
		end
	else
		p1.countUnexpected("open_failed")
		
		return nil
	end
end

return Module