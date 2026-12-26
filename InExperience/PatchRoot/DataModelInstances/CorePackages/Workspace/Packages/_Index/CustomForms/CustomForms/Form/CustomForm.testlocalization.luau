-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local Map = { ["Feature.CustomForms.Label.Percent"] = "{number}%" }

return {
	Format = function(_, p1, p2): string
		-- upvalues: Map (copy)
		return (string.gsub(Map[p1] or p1, "{(%w+)}", function(Match): string
			-- upvalues: p2 (copy)
			return if p2 and p2[Match] ~= nil then tostring(p2[Match]) else "{" .. Match .. "}"
		end))
	end,
	GetLocale = function(): string
		return "en-us"
	end
}