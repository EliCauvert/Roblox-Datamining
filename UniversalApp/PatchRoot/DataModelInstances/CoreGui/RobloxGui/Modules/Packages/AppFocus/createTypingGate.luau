local SignalsModule = require(script:FindFirstAncestor("AppFocus").Parent.Signals)
local CaptureFocusOnMountModule = require(script.Parent.captureFocusOnMount)

return function(p1)
	-- upvalues: CaptureFocusOnMountModule (copy), SignalsModule (copy)
	local function _()
		-- upvalues: p1 (copy), CaptureFocusOnMountModule (upval)
		local FocusedTextBox = p1.getFocusedTextBox()
		
		return FocusedTextBox ~= nil and CaptureFocusOnMountModule.isCapturedOnMount(FocusedTextBox)
	end
	
	local HasFocusedTextBox = p1.getFocusedTextBox() ~= nil
	local IsCapturedOnMount = HasFocusedTextBox
	
	if IsCapturedOnMount then
		local FocusedTextBox = p1.getFocusedTextBox()
		IsCapturedOnMount = FocusedTextBox ~= nil and CaptureFocusOnMountModule.isCapturedOnMount(FocusedTextBox)
	end
	local FocusedTextBox = if IsCapturedOnMount then p1.getFocusedTextBox() else nil
	local NavigateBack = false
	local Signal, Signal2 = SignalsModule.createSignal(HasFocusedTextBox)
	local Signal1, Signal2_1 = SignalsModule.createSignal(HasFocusedTextBox and not IsCapturedOnMount)
	
	local _ = function()
		-- upvalues: HasFocusedTextBox (ref), NavigateBack (ref), IsCapturedOnMount (ref), FocusedTextBox (ref), CaptureFocusOnMountModule (upval), Signal2 (copy), Signal2_1 (copy)
		local HasFocusedTextBox1 = HasFocusedTextBox or NavigateBack
		
		if not HasFocusedTextBox1 then
			IsCapturedOnMount = false
			
			if FocusedTextBox ~= nil then
				CaptureFocusOnMountModule.clearCapturedOnMount(FocusedTextBox)
				FocusedTextBox = nil
			end
		end
		Signal2(HasFocusedTextBox1)
		Signal2_1(HasFocusedTextBox1 and not IsCapturedOnMount)
	end
	
	local OnTextBoxFocusEventResult = p1.onTextBoxFocusEvent(function(p2, FocusedTextBox1)
		-- upvalues: HasFocusedTextBox (ref), FocusedTextBox (ref), CaptureFocusOnMountModule (upval), IsCapturedOnMount (ref), NavigateBack (ref), Signal2 (copy), Signal2_1 (copy), p1 (copy)
		if p2 == "focused" then
			local IsNotFocusedTextBoxMatch: boolean = HasFocusedTextBox and (FocusedTextBox ~= nil and FocusedTextBox ~= FocusedTextBox1)
			HasFocusedTextBox = true
			
			if CaptureFocusOnMountModule.isCapturedOnMount(FocusedTextBox1) then
				IsCapturedOnMount = true
				FocusedTextBox = FocusedTextBox1
			elseif not IsNotFocusedTextBoxMatch then
				IsCapturedOnMount = false
				FocusedTextBox = nil
			end
			local HasFocusedTextBox1 = HasFocusedTextBox or NavigateBack
			
			if not HasFocusedTextBox1 then
				IsCapturedOnMount = false
				
				if FocusedTextBox ~= nil then
					CaptureFocusOnMountModule.clearCapturedOnMount(FocusedTextBox)
					FocusedTextBox = nil
				end
			end
			Signal2(HasFocusedTextBox1)
			Signal2_1(HasFocusedTextBox1 and not IsCapturedOnMount)
			
			return
		else
			if FocusedTextBox ~= nil and FocusedTextBox1 ~= FocusedTextBox then return end
			local FocusedTextBox2 = p1.getFocusedTextBox()
			HasFocusedTextBox = FocusedTextBox2 ~= nil
			
			if FocusedTextBox2 ~= nil then
				if FocusedTextBox ~= nil then
					CaptureFocusOnMountModule.clearCapturedOnMount(FocusedTextBox)
				end
				IsCapturedOnMount = CaptureFocusOnMountModule.isCapturedOnMount(FocusedTextBox2)
				FocusedTextBox = if IsCapturedOnMount then FocusedTextBox2 else nil
			end
			NavigateBack = p1.isActionHeld("NavigateBack")
			local HasFocusedTextBox2 = HasFocusedTextBox or NavigateBack
			
			if not HasFocusedTextBox2 then
				IsCapturedOnMount = false
				
				if FocusedTextBox ~= nil then
					CaptureFocusOnMountModule.clearCapturedOnMount(FocusedTextBox)
					FocusedTextBox = nil
				end
			end
			Signal2(HasFocusedTextBox2)
			Signal2_1(HasFocusedTextBox2 and not IsCapturedOnMount)
		end
	end)
	local NavigateBack1 = p1.onActionReleased("NavigateBack", function()
		-- upvalues: NavigateBack (ref), HasFocusedTextBox (ref), IsCapturedOnMount (ref), FocusedTextBox (ref), CaptureFocusOnMountModule (upval), Signal2 (copy), Signal2_1 (copy)
		if NavigateBack then
			NavigateBack = false
			local HasFocusedTextBox1 = HasFocusedTextBox or NavigateBack
			
			if not HasFocusedTextBox1 then
				IsCapturedOnMount = false
				
				if FocusedTextBox ~= nil then
					CaptureFocusOnMountModule.clearCapturedOnMount(FocusedTextBox)
					FocusedTextBox = nil
				end
			end
			Signal2(HasFocusedTextBox1)
			Signal2_1(HasFocusedTextBox1 and not IsCapturedOnMount)
		end
	end)
	
	return {
		getTextBoxFocused = Signal,
		getTextBoxBlocksBack = Signal1,
		destroy = function()
			-- upvalues: OnTextBoxFocusEventResult (copy), NavigateBack1 (copy)
			OnTextBoxFocusEventResult()
			NavigateBack1()
		end
	}
end