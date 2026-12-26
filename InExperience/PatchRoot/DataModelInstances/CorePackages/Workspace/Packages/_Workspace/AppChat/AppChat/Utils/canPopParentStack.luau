-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

return function(p1): boolean
	if p1 and p1._dangerouslyGetParent then
		local DangerouslyGetParentResult = p1._dangerouslyGetParent()
		local State = DangerouslyGetParentResult and DangerouslyGetParentResult.state
		
		return if State and State.routes then #State.routes > 1 else false
	else
		return false
	end
end