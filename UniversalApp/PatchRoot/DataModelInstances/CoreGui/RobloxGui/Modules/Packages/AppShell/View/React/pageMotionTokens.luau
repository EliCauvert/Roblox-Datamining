local _ = script:FindFirstAncestor("AppShell").Parent

return function(p1)
	local Surface0 = p1.Color.Surface.Surface_0
	
	return {
		isSequentialCovered = true,
		duration = p1.Time.Time_300,
		easing = p1.Ease.StandardOut,
		slideOffset = p1.Size.Size_1600,
		coverColor = Surface0.Color3,
		coverTransparency = Surface0.Transparency
	}
end