-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local FaceExpressionAttributesModule = require(script.Parent.faceExpressionAttributes)
local Prefix = FaceExpressionAttributesModule.PREFIX
local Properties = FaceExpressionAttributesModule.PROPERTIES

local function restoreFaceControls(FaceControls)
	-- upvalues: Properties (copy), Prefix (copy)
	for _, Property in Properties do
		local Attribute: number = FaceControls:GetAttribute(Prefix .. Property)
		
		if typeof(Attribute) == "number" and Attribute == Attribute and math.abs(Attribute) ~= math.huge then
			local ClampedAttribute = math.clamp(Attribute, 0, 1)
			pcall(function()
				-- upvalues: FaceControls (copy), Property (copy), ClampedAttribute (copy)
				FaceControls[Property] = ClampedAttribute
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