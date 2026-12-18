local CollectionService = game:GetService("CollectionService")
local FACSATTRIBUTEPREFIX = require(script.Parent.Parent.Scene3DSnapshot.storeFaceExpressions).FACS_ATTRIBUTE_PREFIX

local function _(Text: string): boolean
	-- upvalues: FACSATTRIBUTEPREFIX (copy)
	return Text == "MarketplaceManifest" or string.sub(Text, 1, #FACSATTRIBUTEPREFIX) == FACSATTRIBUTEPREFIX
end

local function stripInstance(Object)
	-- upvalues: CollectionService (copy), FACSATTRIBUTEPREFIX (copy)
	local Tags = CollectionService:GetTags(Object)
	
	for _, tag in Tags do
		CollectionService:RemoveTag(Object, tag)
	end
	local Flag = false
	
	for attribute in Object:GetAttributes() do
		if attribute ~= "MarketplaceManifest" and string.sub(attribute, 1, #FACSATTRIBUTEPREFIX) ~= FACSATTRIBUTEPREFIX then
			Object:SetAttribute(attribute, nil)
			Flag = true
		end
	end
	return #Tags > 0, Flag
end

return {
	strip = function(Object)
		-- upvalues: stripInstance (copy)
		local Total = 0
		local Total1 = 0
		
		local function _(p1)
			-- upvalues: stripInstance (upval), Total (ref), Total1 (ref)
			local StripInstanceResult, StripInstanceResult2 = stripInstance(p1)
			Total += if StripInstanceResult then 1 else 0
			Total1 += if StripInstanceResult2 then 1 else 0
		end
		
		local StripInstanceResult, StripInstanceResult2 = stripInstance(Object)
		Total += if StripInstanceResult then 1 else 0
		Total1 += if StripInstanceResult2 then 1 else 0
		
		for _, descendant in Object:GetDescendants() do
			local StripInstanceResult1, StripInstanceResult2_1 = stripInstance(descendant)
			Total += if StripInstanceResult1 then 1 else 0
			Total1 += if StripInstanceResult2_1 then 1 else 0
		end
		return Total, Total1
	end
}