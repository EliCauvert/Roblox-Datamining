local Parent = script:FindFirstAncestor("AdaptivityDev").Parent.Parent

return function(p1)
	-- upvalues: Parent (copy)
	return if require(Parent.PlatformFlags.PlatformFlags).FFlagFoundationDisableTokenScaling2 then 1 else p1
end