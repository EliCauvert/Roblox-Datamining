local Parent = script:FindFirstAncestor("MockNonDismissibleDialog").Parent
local GetRuntimeHostFunction = require(Parent.Host.RuntimeHost).getRuntimeHost
local SignalsModule = require(Parent.Signals)

return function(p1)
	-- upvalues: SignalsModule (copy), GetRuntimeHostFunction (copy)
	local Signal, Signal2 = SignalsModule.createSignal(0)
	local Signal1, Signal2_1 = SignalsModule.createSignal(false)
	local Count = 0
	p1.whileAttached(function(p2)
		-- upvalues: Signal (copy), Signal1 (copy), GetRuntimeHostFunction (upval), Signal2_1 (copy)
		local DelayResult = nil
		p2.onDispose(function()
			-- upvalues: DelayResult (ref)
			if DelayResult then
				DelayResult()
				DelayResult = nil
			end
		end)
		p2.effect(function(p3)
			-- upvalues: Signal (upval), Signal1 (upval), DelayResult (ref), GetRuntimeHostFunction (upval), Signal2_1 (upval)
			Signal(p3)
			
			if not Signal1(p3) then return end
			if DelayResult then
				DelayResult()
			end
			local RuntimeHost = GetRuntimeHostFunction()
			DelayResult = RuntimeHost.clock.delay(2, function()
				-- upvalues: DelayResult (upval), Signal2_1 (upval), RuntimeHost (copy)
				DelayResult = nil
				Signal2_1(false)
				RuntimeHost.navigation.navigate("MockRootDetail")
			end)
		end)
	end)
	
	local function onContinue()
		-- upvalues: GetRuntimeHostFunction (upval)
		GetRuntimeHostFunction().navigation.goBack()
	end
	
	local list = { { text = "Continue", onActivated = onContinue } }
	
	return {
		onSwitchTab = function()
			-- upvalues: Count (ref), Signal2_1 (copy), Signal2 (copy)
			Count += 1
			Signal2_1(true)
			Signal2(Count)
		end,
		onContinue = onContinue,
		continueActions = function()
			-- upvalues: list (copy)
			return list
		end,
		onPresentAnother = function()
			-- upvalues: GetRuntimeHostFunction (upval)
			local Callback = nil
			
			local function closeDialog()
				-- upvalues: Callback (ref)
				if Callback then
					Callback()
				end
			end
			
			Callback = GetRuntimeHostFunction().showDialog({
				title = "Another dialog",
				body = "Shown after the gate.",
				isLocalized = true,
				actions = {
					{
						text = "Confirm",
						variant = "Emphasis",
						onActivated = closeDialog
					},
					{
						text = "Cancel",
						variant = "Standard",
						onActivated = closeDialog
					}
				},
				onDismiss = closeDialog
			})
		end,
		onPresentRouted = function()
			-- upvalues: GetRuntimeHostFunction (upval)
			GetRuntimeHostFunction().navigation.navigate("MockDialog")
		end
	}
end