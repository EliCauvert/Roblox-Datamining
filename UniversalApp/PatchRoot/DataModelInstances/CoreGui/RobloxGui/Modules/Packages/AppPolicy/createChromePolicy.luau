local Parent = script:FindFirstAncestor("AppPolicy").Parent
local GetRuntimeHostFunction = require(Parent.Host.RuntimeHost).getRuntimeHost
local GetScrollAwayEnabledModule = require(script.Parent.getScrollAwayEnabled)
local GetSplitPanePolicyModule = require(script.Parent.getSplitPanePolicy)
local HostFlagsModule = require(Parent.PlatformFlags.hostFlags)

return function(p1, p2)
	-- upvalues: GetRuntimeHostFunction (copy), GetScrollAwayEnabledModule (copy), HostFlagsModule (copy), GetSplitPanePolicyModule (copy)
	local P0 = p1 or GetRuntimeHostFunction().experiments
	local ScrollAwayEnabledModule = GetScrollAwayEnabledModule(P0)
	
	local function _(p3)
		-- upvalues: P0 (copy), p2 (copy), GetRuntimeHostFunction (upval)
		local UseGridPageLayout = P0.policy("UseGridPageLayout", p3)
		
		return if UseGridPageLayout == nil then (p2 or GetRuntimeHostFunction().device).defaultsToGridPageLayout() else UseGridPageLayout == true
	end
	
	local v1 = nil
	
	return table.freeze({
		isScrollAwayEnabled = function()
			-- upvalues: ScrollAwayEnabledModule (copy)
			return ScrollAwayEnabledModule
		end,
		isActionAvailable = function(p3, p4, p5)
			-- upvalues: P0 (copy), p2 (copy), GetRuntimeHostFunction (upval), HostFlagsModule (upval)
			if p3 == "userInfo" then
				local HasLocalUserResult = false
				
				if p4.supportPaneMode(p5) == "collapsed" then
					local UseGridPageLayout = P0.policy("UseGridPageLayout", p5)
					HasLocalUserResult = if UseGridPageLayout == nil then (p2 or GetRuntimeHostFunction().device).defaultsToGridPageLayout() and GetRuntimeHostFunction().identity.localUser(p5) ~= nil else UseGridPageLayout == true and GetRuntimeHostFunction().identity.localUser(p5) ~= nil
				end
				return HasLocalUserResult
			else
				if p3 ~= "splitPane" then
					return if p3 == "notifications" then P0.policy("Notifications", p5) == true and (not HostFlagsModule().FFlagNotificationsComplianceShouldRestrictStream or P0.policy("notificationsCanAccessStream", p5) ~= true) else p3 ~= "search" or P0.policy("SearchBar", p5) == true
				end
				local CanSplit = false
				
				if p4.supportPaneMode(p5) == "collapsed" then
					CanSplit = p4.canSplit(p5)
					
					if CanSplit then
						CanSplit = p4.hasSupportContent(p5)
						
						if CanSplit then
							CanSplit = true
							
							if p4.preferredInput(p5) == "Directional" then
								if HostFlagsModule().FFlagSplitPaneMicroGamepadPointerControls then
									return (p4.isTvRemote(p5))
								end
								CanSplit = false
							end
						end
					end
				end
				return CanSplit
			end
		end,
		getTitleKey = function(p3, p4)
			-- upvalues: P0 (copy)
			local PolicyTitle = p3.policyTitle
			
			return if PolicyTitle == nil or P0.policy(PolicyTitle.policy, p4) ~= true then p3.titleKey else PolicyTitle.titleKey
		end,
		getSplitPanePolicy = function()
			-- upvalues: v1 (ref), GetSplitPanePolicyModule (upval)
			local V7 = v1 or GetSplitPanePolicyModule()
			v1 = V7
			
			return V7
		end
	})
end