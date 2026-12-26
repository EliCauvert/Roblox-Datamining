-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

game:DefineFastString("PioneerLaunchPlaceId", "")

return function()
	local Number: number? = tonumber(game:GetFastString("PioneerLaunchPlaceId"))
	
	return if Number and not (Number <= 0) then Number else nil
end