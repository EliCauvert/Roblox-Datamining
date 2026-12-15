return function(p1): boolean
	return p1 ~= nil and (p1.VRSessionActive and not p1.VREnabled)
end