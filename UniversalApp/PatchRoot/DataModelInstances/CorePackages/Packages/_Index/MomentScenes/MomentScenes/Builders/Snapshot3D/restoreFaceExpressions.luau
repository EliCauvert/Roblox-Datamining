local FaceExpressionAttributesModule = require(script.Parent.faceExpressionAttributes)
local PREFIX = FaceExpressionAttributesModule.PREFIX
local PROPERTIES = FaceExpressionAttributesModule.PROPERTIES

local function restoreFaceControls(FaceControls)
	-- upvalues: PROPERTIES (copy), PREFIX (copy)
	for _, pROPERTy in PROPERTIES do
		local Attribute: number = FaceControls:GetAttribute(PREFIX .. pROPERTy)
		
		if typeof(Attribute) == "number" and Attribute == Attribute and math.abs(Attribute) ~= 1e999 then
			local ClampedValue = math.clamp(Attribute, 0, 1)
			pcall(function()
				-- upvalues: FaceControls (copy), pROPERTy (copy), ClampedValue (copy)
				FaceControls[pROPERTy] = ClampedValue
			end)
		end
	end
end

return function(Object)
	-- upvalues: restoreFaceControls (copy)
	for _, FaceControls in Object:GetDescendants() do
		if FaceControls:IsA("FaceControls") then
			restoreFaceControls(FaceControls)
		end
	end
end