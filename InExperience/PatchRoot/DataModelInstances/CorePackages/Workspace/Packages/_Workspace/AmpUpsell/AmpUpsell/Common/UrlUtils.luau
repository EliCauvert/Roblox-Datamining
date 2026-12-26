-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local UrlBase = require(script:FindFirstAncestor("AmpUpsell").Parent.UrlBuilder).UrlBase

return {
	buildAmpWizardUrl = function(Text, Text1, Text2, Text3): string
		-- upvalues: UrlBase (copy)
		local Text4 = UrlBase.new("www") .. "/amp-wizard?feature_name=" .. Text .. "&namespace=" .. Text1
		
		if Text2 then
			Text4 ..= "&entry_point=" .. Text2
		end
		if Text3 then
			Text4 ..= "&returnpage=" .. Text3
		end
		return Text4
	end
}