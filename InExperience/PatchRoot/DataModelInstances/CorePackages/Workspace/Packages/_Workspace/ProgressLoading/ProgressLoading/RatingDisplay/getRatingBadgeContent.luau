local _ = require(script:FindFirstAncestor("ProgressLoading").Parent.DataHydration.ExperienceGuidelines)
local _ = require(script.Parent.RatingBadgeView)

local function toIcon(FullIconVariant)
	local ContentId = if type(FullIconVariant) == "table" then FullIconVariant.contentId else nil
	local AspectRatio = if type(FullIconVariant) == "table" then FullIconVariant.aspectRatio else nil
	
	return if type(ContentId) == "string" and ContentId ~= "" and type(AspectRatio) == "number" and AspectRatio > 0 then { image = ContentId, aspectRatio = AspectRatio } else nil
end

local function appendStrings(List, InteractiveElementsStrings)
	if type(InteractiveElementsStrings) ~= "table" then return end
	for _, interactiveElementsString in InteractiveElementsStrings do
		if type(interactiveElementsString) == "string" and interactiveElementsString ~= "" then
			table.insert(List, interactiveElementsString)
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
			icon = toIcon(p1.fullIconVariant)
		}
	else
		return nil
	end
end