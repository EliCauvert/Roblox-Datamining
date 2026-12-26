-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local FoundationModule = require(BuildExperience.Parent.Foundation)
local EscapeRichTextModule = require(BuildExperience.utils.escapeRichText)
local IconRichText = FoundationModule.Utility.getIconRichText(FoundationModule.Enums.IconName.TwoPeople)

return function(p1, p2, p3)
	-- upvalues: EscapeRichTextModule (copy), IconRichText (copy)
	if p2 then
		local p4 = p1 or (if p3 == nil then nil else EscapeRichTextModule(p3))
		
		return if p4 == nil then IconRichText else `{IconRichText} {p4}`
	else
		return p1
	end
end