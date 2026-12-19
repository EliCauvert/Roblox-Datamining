local GetRuntimeHostFunction = require(script:FindFirstAncestor("MockProgressivePromotion").Parent.Host.RuntimeHost).getRuntimeHost

return function(_)
	-- upvalues: GetRuntimeHostFunction (copy)
	return {
		onExpand = function()
			-- upvalues: GetRuntimeHostFunction (upval)
			GetRuntimeHostFunction().navigation.navigate("MockPromotedScreen")
		end
	}
end