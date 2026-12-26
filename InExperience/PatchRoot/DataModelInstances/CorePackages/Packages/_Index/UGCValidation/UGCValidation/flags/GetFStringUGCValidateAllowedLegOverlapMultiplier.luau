-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

game:DefineFastString("UGCValidateAllowedLegOverlapMultiplier", "0.25")
local Module = {
	asString = function()
		return game:GetFastString("UGCValidateAllowedLegOverlapMultiplier")
	end
}

function Module.asNumber(): number
	-- upvalues: Module (copy)
	return (tonumber(Module.asString()))
end

return Module