local Success = nil

return function()
	-- upvalues: Success (ref)
	if Success == nil then
		local TextBox = Instance.new("TextBox")
		Success = pcall(function()
			-- upvalues: TextBox (copy)
			TextBox.ManualFocusRelease = false
		end)
		TextBox:Destroy()
	end
	return Success
end