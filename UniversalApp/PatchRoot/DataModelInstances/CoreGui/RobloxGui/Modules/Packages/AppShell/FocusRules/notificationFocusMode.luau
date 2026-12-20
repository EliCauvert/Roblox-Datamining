local SignalsModule = require(script:FindFirstAncestor("AppShell").Parent.Signals)

return {
	start = function(p1)
		-- upvalues: SignalsModule (copy)
		local Layout = p1.layout
		local Frames = p1.frames
		local Manager = p1.manager
		local InputStore = p1.inputStore
		local Requests = p1.shell.requests
		local HoldKeyResult = Manager.holdKey({
			action = "HoldToEnterOverlay",
			enabled = function(p2)
				-- upvalues: InputStore (copy), Layout (copy)
				return InputStore.getPreferredInput(p2) == "Directional" and Layout.notificationHoldAvailable(p2)
			end,
			onHoldChanged = Requests.setNotificationHeldSince,
			onComplete = function()
				-- upvalues: Requests (copy)
				Requests.setNotificationFocused(true)
			end
		})
		
		local function leaveNotificationFocus(): boolean
			-- upvalues: Requests (copy)
			Requests.setNotificationFocused(false)
			
			return true
		end
		
		local OpenScopeResult = nil
		
		local function _()
			-- upvalues: OpenScopeResult (ref), p1 (copy)
			local OpenScopeResult1 = OpenScopeResult
			
			if OpenScopeResult1 ~= nil then
				OpenScopeResult = nil
				p1.notificationRoot = nil
				OpenScopeResult1.close()
			end
		end
		
		local Effect = SignalsModule.createEffect(function(p2)
			-- upvalues: Frames (copy), Requests (copy), OpenScopeResult (ref), p1 (copy), Manager (copy), leaveNotificationFocus (copy)
			local NotificationResult = Frames.notification(p2)
			local NotificationFocusedResult = Requests.notificationFocused(p2)
			
			if OpenScopeResult ~= nil and (not NotificationFocusedResult or NotificationResult ~= p1.notificationRoot) then
				local OpenScopeResult1 = OpenScopeResult
				
				if OpenScopeResult1 ~= nil then
					OpenScopeResult = nil
					p1.notificationRoot = nil
					OpenScopeResult1.close()
				end
			end
			if NotificationFocusedResult and NotificationResult ~= nil and OpenScopeResult == nil then
				p1.notificationRoot = NotificationResult
				OpenScopeResult = Manager.openScope({
					isModal = true,
					autoFocus = true,
					root = NotificationResult,
					targets = function(p3)
						-- upvalues: Frames (upval), NotificationResult (copy)
						local NotificationTargetResult = Frames.notificationTarget(p3)
						
						return if NotificationTargetResult then { NotificationTargetResult, NotificationResult } else { NotificationResult }
					end,
					onBack = function()
						-- upvalues: leaveNotificationFocus (upval)
						return leaveNotificationFocus
					end
				})
			end
		end)
		
		return function()
			-- upvalues: HoldKeyResult (copy), Effect (copy), OpenScopeResult (ref), p1 (copy)
			HoldKeyResult()
			Effect()
			local OpenScopeResult1 = OpenScopeResult
			
			if OpenScopeResult1 ~= nil then
				OpenScopeResult = nil
				p1.notificationRoot = nil
				OpenScopeResult1.close()
			end
		end
	end
}