-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local ContentProvider = game:GetService("ContentProvider")
local BuildExperienceProductionTemplatePlaceId = game:DefineFastString("BuildExperienceProductionTemplatePlaceId", "95206881")
local Data = {
	sitetest3 = 70389767,
	sitetest1 = 75308808508742,
	production = game:DefineFastFlag("BuildExperienceConfigurableProductionTemplatePlaceId", false) and tonumber(BuildExperienceProductionTemplatePlaceId) or 95206881
}

return function()
	-- upvalues: ContentProvider (copy), Data (copy)
	local Success, Result = pcall(function()
		-- upvalues: ContentProvider (upval)
		return ContentProvider.BaseUrl
	end)
	local Text = if Success and typeof(Result) == "string" then Result else ""
	
	return if string.find(Text, "sitetest3", 1, true) then Data.sitetest3 elseif string.find(Text, "sitetest1", 1, true) then Data.sitetest1 else Data.production
end