-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

game:DefineFastFlag("JoinWithoutMicPermissions3", false)
local v1 = true

return function(p1)
	-- upvalues: v1 (ref)
	if p1 ~= nil then
		v1 = p1
	end
	return game:GetFastFlag("JoinWithoutMicPermissions3") and v1
end