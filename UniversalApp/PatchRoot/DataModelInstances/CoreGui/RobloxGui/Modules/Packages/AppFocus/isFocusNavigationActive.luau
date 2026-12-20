local _ = script:FindFirstAncestor("AppFocus").Parent

return function(p1, p2, p3): boolean
	return p1.getLastInputMode(p3) == "Focus" or p2 and not p1.getGamepadCursorEnabled(p3)
end