-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.0ms ]]

local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local Parent = AvatarWorkshop.Parent
local ModelViewportModule = require(Parent.ModelViewport)
local ReactModule = require(Parent.React)
local AvatarPreviewFocusModule = require(script.Parent.AvatarPreviewFocus)
local _ = require(AvatarWorkshop.Stores.AvatarStateTypes)
local _ = require(AvatarWorkshop.Constants.InventoryPagesData)
local ModelInfo = { kind = "model" }

local function getBodyParts(Object)
	local Parts = {}
	
	for _, Part in Object:GetChildren() do
		if Part:IsA("BasePart") and Part.Name ~= "HumanoidRootPart" then
			table.insert(Parts, Part)
		end
	end
	return Parts
end

local function resolveFocus(PageData, p1, p2)
	-- upvalues: AvatarPreviewFocusModule (copy), getBodyParts (copy), ModelViewportModule (copy), ModelInfo (copy)
	local FocusType = PageData and PageData.focusType
	local FocusParts = if FocusType then AvatarPreviewFocusModule.getFocusParts(p2, p1.rigType, FocusType) else getBodyParts(p2)
	local PartsBounds = ModelViewportModule.getPartsBounds(FocusParts)
	
	return if PartsBounds then {
		kind = "box",
		cframe = PartsBounds.cframe,
		size = PartsBounds.size,
		padding = if PageData then PageData.focusPadding else nil
	} else ModelInfo
end

local function getBodySignature(p1): string
	local HumanoidDescription = p1.humanoidDescription
	
	return string.format("%s|%d|%d|%d|%d|%d|%d|%f|%f|%f|%f|%f|%f", tostring(p1.rigType), HumanoidDescription.Head, HumanoidDescription.Torso, HumanoidDescription.LeftArm, HumanoidDescription.RightArm, HumanoidDescription.LeftLeg, HumanoidDescription.RightLeg, HumanoidDescription.HeightScale, HumanoidDescription.WidthScale, HumanoidDescription.DepthScale, HumanoidDescription.HeadScale, HumanoidDescription.BodyTypeScale, HumanoidDescription.ProportionScale)
end

return function(PageData, p1, p2)
	-- upvalues: ReactModule (copy), ModelInfo (copy), resolveFocus (copy)
	local UseRefResult = ReactModule.useRef(nil)
	
	if not p2 then
		UseRefResult.current = nil
		
		return ModelInfo
	end
	local HumanoidDescription = p1.humanoidDescription
	local Formatted = string.format("%s|%d|%d|%d|%d|%d|%d|%f|%f|%f|%f|%f|%f", tostring(p1.rigType), HumanoidDescription.Head, HumanoidDescription.Torso, HumanoidDescription.LeftArm, HumanoidDescription.RightArm, HumanoidDescription.LeftLeg, HumanoidDescription.RightLeg, HumanoidDescription.HeightScale, HumanoidDescription.WidthScale, HumanoidDescription.DepthScale, HumanoidDescription.HeadScale, HumanoidDescription.BodyTypeScale, HumanoidDescription.ProportionScale)
	local Current = UseRefResult.current
	
	if not Current or Current.pageData ~= PageData or Current.bodySignature ~= Formatted then
		UseRefResult.current = {
			pageData = PageData,
			bodySignature = Formatted,
			focus = resolveFocus(PageData, p1, p2)
		}
	end
	return UseRefResult.current.focus
end