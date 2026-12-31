local _ = require(script:FindFirstAncestor("AvatarWorkshop").Stores.AvatarStateTypes)

local function _(p1, p2): boolean
	return p2 == nil or math.abs(p1 - p2) < 0.0001
end

return function(HumanoidDescription, p1): boolean
	local Flag = false
	local HeightScale = HumanoidDescription.HeightScale
	local Height = p1.height
	
	if Height ~= nil and math.abs(HeightScale - Height) >= 0.0001 then
		HumanoidDescription.HeightScale = p1.height
		Flag = true
	end
	local WidthScale = HumanoidDescription.WidthScale
	local Width = p1.width
	
	if Width ~= nil and math.abs(WidthScale - Width) >= 0.0001 then
		HumanoidDescription.WidthScale = p1.width
		Flag = true
	end
	local HeadScale = HumanoidDescription.HeadScale
	local Head = p1.head
	
	if Head ~= nil and math.abs(HeadScale - Head) >= 0.0001 then
		HumanoidDescription.HeadScale = p1.head
		Flag = true
	end
	local DepthScale = HumanoidDescription.DepthScale
	local Depth = p1.depth
	
	if Depth ~= nil and math.abs(DepthScale - Depth) >= 0.0001 then
		HumanoidDescription.DepthScale = p1.depth
		Flag = true
	end
	local ProportionScale = HumanoidDescription.ProportionScale
	local Proportion = p1.proportion
	
	if Proportion ~= nil and math.abs(ProportionScale - Proportion) >= 0.0001 then
		HumanoidDescription.ProportionScale = p1.proportion
		Flag = true
	end
	local BodyTypeScale = HumanoidDescription.BodyTypeScale
	local BodyType = p1.bodyType
	
	if BodyType ~= nil and math.abs(BodyTypeScale - BodyType) >= 0.0001 then
		HumanoidDescription.BodyTypeScale = p1.bodyType
		Flag = true
	end
	return Flag
end