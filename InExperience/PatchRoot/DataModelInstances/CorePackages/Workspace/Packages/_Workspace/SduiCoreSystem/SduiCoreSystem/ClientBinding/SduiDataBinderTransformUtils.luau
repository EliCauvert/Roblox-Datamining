-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local LocalizationService = game:GetService("LocalizationService")

return {
	snakeToCamel = function(Text: string): string
		return Text:gsub("_(%l)", function(Text: string): string
			return Text:upper()
		end)
	end,
	protobufTimestampToLocalTimeString = function(p1)
		-- upvalues: LocalizationService (copy)
		if p1 == nil then
			return nil
		elseif p1.seconds then
			return DateTime.fromUnixTimestamp(p1.seconds):FormatLocalTime("ll", LocalizationService.RobloxLocaleId)
		else
			return (tostring(p1))
		end
	end
}