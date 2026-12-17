local function _(Platform, p1): boolean
	return not p1 and (Platform == Enum.Platform.IOS or Platform == Enum.Platform.Android)
end

return {
	shouldSubmitOnFocusLost = function(p1, Input, Platform, p2): boolean
		return Input and Input.KeyCode == Enum.KeyCode.Return or p1 and not (not p2 and (Platform == Enum.Platform.IOS or Platform == Enum.Platform.Android))
	end,
	submit = function(TextBox, Callback: (any) -> ())
		if TextBox:IsFocused() then
			TextBox:ReleaseFocus()
		end
		if Callback then
			Callback(TextBox.Text or "")
		end
	end
}