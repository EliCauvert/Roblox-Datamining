-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local ConfigModule = require(script:FindFirstAncestor("ExpChat").Config)

return function(Text: string, p1, p2): string
	-- upvalues: ConfigModule (copy)
	local p3 = p1 or ConfigModule.ChatWindowFont
	local Formatted = string.format("<font transparency='1.0' family='%s' weight='%s' size='%s'><stroke transparency='1.0'>%s</stroke></font>", p3.Family, string.gsub(tostring(p3.Weight), "Enum.FontWeight.", ""), p2 or ConfigModule.ChatWindowTextSize, (string.gsub(Text, "transparency=[\"']%d%.?%d*[\"']", "transparency='1.0'")))
	
	if p3.Style == Enum.FontStyle.Italic then
		Formatted = "<i>" .. Formatted .. "</i>"
	end
	return Formatted
end