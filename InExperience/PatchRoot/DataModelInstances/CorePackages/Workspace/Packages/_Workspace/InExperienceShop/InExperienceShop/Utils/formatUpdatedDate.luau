-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local LocalizationService = game:GetService("LocalizationService")

return function(p1)
	-- upvalues: LocalizationService (copy)
	if p1 == nil or p1 == "" then
		return nil
	end
	local _DateTime = DateTime.fromIsoDate(p1)
	
	if _DateTime == nil then
		return p1
	else
		return _DateTime:FormatLocalTime("ll", LocalizationService.RobloxLocaleId)
	end
end