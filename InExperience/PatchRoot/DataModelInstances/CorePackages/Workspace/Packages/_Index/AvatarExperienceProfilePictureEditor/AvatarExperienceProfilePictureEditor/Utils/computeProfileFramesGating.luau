-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local function shouldShowProfileFrames(p1, p2, p3) --[[ Line: 18 | Recovered 1 call inlined by the compiler ]]
	return if p1 then not p2 or p3 else false
end

return function(p1, p2, p3, p4, AmpAccessError)
	-- upvalues: shouldShowProfileFrames (copy)
	local ShouldShowProfileFrames = shouldShowProfileFrames(p1, p2, p3)
	
	return {
		shouldShowFrames = ShouldShowProfileFrames,
		shouldShowUpsell = ShouldShowProfileFrames and (p4 and not AmpAccessError),
		canEquipFrame = ShouldShowProfileFrames and (p3 and not AmpAccessError),
		ampAccessError = AmpAccessError
	}
end