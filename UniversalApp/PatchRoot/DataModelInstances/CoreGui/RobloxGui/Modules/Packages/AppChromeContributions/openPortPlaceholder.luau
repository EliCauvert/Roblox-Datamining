local Parent = script:FindFirstAncestor("AppChromeContributions").Parent

local function openPortPlaceholder(Surface)
	-- upvalues: Parent (copy)
	return require(Parent.Host.RuntimeHost).getRuntimeHost().showDialog({
		route = "PortPlaceholder",
		routeParameters = { surface = Surface }
	})
end

return table.freeze({
	notificationStream = function()
		-- upvalues: openPortPlaceholder (copy)
		return openPortPlaceholder("NotificationStream")
	end,
	purchaseRobux = function()
		-- upvalues: openPortPlaceholder (copy)
		return openPortPlaceholder("PurchaseRobux")
	end
})