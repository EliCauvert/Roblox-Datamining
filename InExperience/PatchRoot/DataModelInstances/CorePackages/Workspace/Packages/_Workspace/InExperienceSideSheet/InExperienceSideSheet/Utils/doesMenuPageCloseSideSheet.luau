-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local Set = {
	ExitModalPage = true,
	LeaveGamePage = true,
	LeaveGameToHomePage = true,
	LeaveGameUpsellPage = true,
	ResetCharacter = true
}

return function(p1): boolean
	-- upvalues: Set (copy)
	return p1 ~= nil and Set[p1] == true
end