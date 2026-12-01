return function(p1, p2)
	return {
		["radius-medium bg-surface-200"] = not p2,
		["row gap-medium padding-small radius-medium bg-surface-200"] = p2,
		["size-full-2600"] = p1,
		["size-full-1500"] = not p1
	}
end