local function hasText(p1)
	return p1.Text
end

local function _(TextBox)
	-- upvalues: hasText (copy)
	return if pcall(hasText, TextBox) and not TextBox:IsA("TextBox") then TextBox.Text else ""
end

return {
	getNodeText = function(TextBox)
		-- upvalues: hasText (copy)
		return if pcall(hasText, TextBox) and not TextBox:IsA("TextBox") then TextBox.Text else ""
	end
}