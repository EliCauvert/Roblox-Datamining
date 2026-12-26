-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.4ms ]]

local _ = require(script:FindFirstAncestor("ProgressLoading").Parent.DataHydration.ExperienceGuidelines)
local _ = require(script.Parent.RatingBadgeView)

local function toIcon(MinimizedIconVariant)
	local ContentId = if type(MinimizedIconVariant) == "table" then MinimizedIconVariant.contentId else nil
	local AspectRatio = if type(MinimizedIconVariant) == "table" then MinimizedIconVariant.aspectRatio else nil
	
	return if type(ContentId) == "string" and ContentId ~= "" and type(AspectRatio) == "number" and AspectRatio > 0 then { image = ContentId, aspectRatio = AspectRatio } else nil
end

local function appendStrings(List, InteractiveElementsStrings)
	if type(InteractiveElementsStrings) ~= "table" then return end
	for _, InteractiveElementsString in InteractiveElementsStrings do
		if type(InteractiveElementsString) == "string" and InteractiveElementsString ~= "" then
			table.insert(List, InteractiveElementsString)
		end
	end
end

return function(p1, Separator: string)
	-- upvalues: appendStrings (copy), toIcon (copy)
	local Rating = if p1 then p1.rating else nil
	
	if p1 and type(Rating) == "string" and Rating ~= "" then
		local List = {}
		appendStrings(List, p1.localizedDescriptorStrings)
		local Iarc = p1.iarc
		appendStrings(List, if type(Iarc) == "table" then Iarc.interactiveElementsStrings else nil)
		
		return {
			title = Rating,
			description = if #List > 0 then table.concat(List, Separator) else nil,
			icon = toIcon(p1.minimizedIconVariant)
		}
	else
		return nil
	end
end