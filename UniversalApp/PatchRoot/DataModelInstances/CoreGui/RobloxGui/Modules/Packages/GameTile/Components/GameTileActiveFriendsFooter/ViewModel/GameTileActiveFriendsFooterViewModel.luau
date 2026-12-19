local _ = script:FindFirstAncestor("Components").Parent.Parent
local BuildActiveFriendsFooterModule = require(script.Parent.buildActiveFriendsFooter)

return function(p1)
	-- upvalues: BuildActiveFriendsFooterModule (copy)
	local v1 = nil
	
	return {
		footerState = function(p2)
			-- upvalues: BuildActiveFriendsFooterModule (upval), p1 (copy), v1 (ref)
			local BuildResult = BuildActiveFriendsFooterModule.build(p1.inputs(p2), p2 or false)
			local v2 = v1
			
			if v2 == nil or not BuildActiveFriendsFooterModule.isSame(v2, BuildResult) then
				v1 = BuildResult
				
				return BuildResult
			else
				return v2
			end
		end,
		onActivated = function()
			-- upvalues: p1 (copy)
			if p1.peekInputs().onActivated ~= nil then
				local OnActivatedFunction: () -> () = p1.peekInputs().onActivated
				
				if OnActivatedFunction then
					OnActivatedFunction()
				end
			end
		end
	}
end