local ScrollToTopModule = require(script:FindFirstAncestor("SduiVerticalFeed").Parent.PageRuntime.View.React.scrollToTop)

return function(p1, p2)
	-- upvalues: ScrollToTopModule (copy)
	ScrollToTopModule(p1, p2)
end