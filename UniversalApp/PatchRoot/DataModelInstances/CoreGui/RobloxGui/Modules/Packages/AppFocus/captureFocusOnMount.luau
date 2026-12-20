return {
	captureFocusOnMount = function(TextBox)
		TextBox:SetAttribute("CapturedOnMount", true)
		TextBox:CaptureFocus()
	end,
	clearCapturedOnMount = function(Object)
		Object:SetAttribute("CapturedOnMount", nil)
	end,
	isCapturedOnMount = function(Object): boolean
		return Object:GetAttribute("CapturedOnMount") == true
	end,
	markCapturedOnMount = function(Object)
		Object:SetAttribute("CapturedOnMount", true)
	end
}