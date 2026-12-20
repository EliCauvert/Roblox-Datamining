local _ = script:FindFirstAncestor("Data").Parent
local ObserveUserIdModule = require(script.Parent.observeUserId)

return {
	observeIdentity = function(p1, p2, p3)
		-- upvalues: ObserveUserIdModule (copy)
		local UserIdResult = p1.userId(false)
		
		return ObserveUserIdModule(p1, function(p4)
			-- upvalues: UserIdResult (ref), p2 (copy), p3 (copy)
			local UserIdResult1 = UserIdResult
			local None: string = if UserIdResult1 == p4 then "none" elseif p2 == "keep" then "fence" elseif UserIdResult1 == nil then "none" else "fenceAndClear"
			UserIdResult = p4
			
			if None == "none" then return end
			p3.fence()
			
			if None == "fenceAndClear" then
				p3.clear()
				
				if p3.clearUser then
					p3.clearUser(UserIdResult1)
				end
			end
			if p3.fenced then
				p3.fenced()
			end
		end)
	end,
	identityTransition = function(p1, p2, p3): string
		return if p2 == p3 then "none" elseif p1 == "keep" then "fence" elseif p2 == nil then "none" else "fenceAndClear"
	end
}