local _ = script:FindFirstAncestor("UserSettings")

return table.freeze({
	UpdateAccountTheme = table.freeze({
		call = function(p1)
			return require(script.UpdateAccountTheme).call(p1)
		end
	})
})