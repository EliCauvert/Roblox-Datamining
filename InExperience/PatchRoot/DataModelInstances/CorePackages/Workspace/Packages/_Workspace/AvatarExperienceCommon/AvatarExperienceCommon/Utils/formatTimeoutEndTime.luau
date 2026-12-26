-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local LocalizationService = game:GetService("LocalizationService")

return function(p1, p2)
	-- upvalues: LocalizationService (copy)
	if not p1 or p1 == "" then
		return nil
	end
	local Success, Result = pcall(function()
		-- upvalues: p1 (copy)
		return DateTime.fromIsoDate(p1)
	end)
	
	if Success and Result then
		return Result:FormatLocalTime(p2 or "M/D, LT", LocalizationService.RobloxLocaleId)
	else
		return nil
	end
end