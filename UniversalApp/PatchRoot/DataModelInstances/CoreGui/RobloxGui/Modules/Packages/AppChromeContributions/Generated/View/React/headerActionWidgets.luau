local Parent = script:FindFirstAncestor("AppChromeContributions").Parent

return table.freeze({
	userInfo = function()
		-- upvalues: Parent (copy)
		return require(Parent.AppChromeContributions.View.React.UserInfoHeaderWidget)
	end,
	search = function()
		-- upvalues: Parent (copy)
		return require(Parent.AppChromeContributions.View.React.SearchHeaderWidget)
	end,
	notifications = function()
		-- upvalues: Parent (copy)
		return require(Parent.AppChromeContributions.View.React.NotificationsHeaderWidget)
	end,
	buyRobux = function()
		-- upvalues: Parent (copy)
		return require(Parent.AppChromeContributions.View.React.BuyRobuxHeaderWidget)
	end,
	splitPane = function()
		-- upvalues: Parent (copy)
		return require(Parent.AppChromeContributions.View.React.SplitPaneHeaderWidget)
	end
})