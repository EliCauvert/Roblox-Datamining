-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.5ms ]]

local Parent = script.Parent.Parent.Parent
local ConstantsModule = require(Parent.Constants)
local _ = require(Parent.util.Types)
local ValidationEnumsModule = require(Parent.validationSystem.ValidationEnums)
local ErrorSourceStringsModule = require(Parent.validationSystem.ErrorSourceStrings)
local BoundsCalculatorModule = require(Parent.util.BoundsCalculator)
local GetFFlagUGCValidateNoMeshBelowFeetModule = require(Parent.flags.getFFlagUGCValidateNoMeshBelowFeet)
game:DefineFastString("UGCValidateMaxMeshBelowFeet", "0.1")
local Categories = { ValidationEnumsModule.UploadCategory.FULL_BODY }
local RequiredData = {
	ValidationEnumsModule.SharedDataMember.rootInstance,
	ValidationEnumsModule.SharedDataMember.renderMeshesData
}
local List = {
	ConstantsModule.NAMED_R15_BODY_PARTS.LeftUpperLeg,
	ConstantsModule.NAMED_R15_BODY_PARTS.LeftLowerLeg,
	ConstantsModule.NAMED_R15_BODY_PARTS.LeftFoot,
	ConstantsModule.NAMED_R15_BODY_PARTS.RightUpperLeg,
	ConstantsModule.NAMED_R15_BODY_PARTS.RightLowerLeg,
	ConstantsModule.NAMED_R15_BODY_PARTS.RightFoot
}
local PartNames = {
	ConstantsModule.NAMED_R15_BODY_PARTS.Head,
	ConstantsModule.NAMED_R15_BODY_PARTS.UpperTorso,
	ConstantsModule.NAMED_R15_BODY_PARTS.LowerTorso,
	ConstantsModule.NAMED_R15_BODY_PARTS.LeftUpperArm,
	ConstantsModule.NAMED_R15_BODY_PARTS.LeftLowerArm,
	ConstantsModule.NAMED_R15_BODY_PARTS.LeftHand,
	ConstantsModule.NAMED_R15_BODY_PARTS.RightUpperArm,
	ConstantsModule.NAMED_R15_BODY_PARTS.RightLowerArm,
	ConstantsModule.NAMED_R15_BODY_PARTS.RightHand
}

local function getMeshBottom(p1, PartName) --[[ Line: 53 | Recovered 2 calls inlined by the compiler ]]
	local v1 = p1[PartName]
	local MinMeshCorner = v1 and v1.boundsData.minMeshCorner
	
	return if MinMeshCorner then MinMeshCorner.Y else nil
end

return {
	categories = Categories,
	requiredData = RequiredData,
	fflag = GetFFlagUGCValidateNoMeshBelowFeetModule,
	expectedFailures = {},
	run = function(p1, p2)
		-- upvalues: BoundsCalculatorModule (copy), List (copy), PartNames (copy), ErrorSourceStringsModule (copy), getMeshBottom (copy)
		local Parts = {}
		
		for _, Part in p2.rootInstance:GetChildren() do
			if Part:IsA("MeshPart") then
				Parts[Part.Name] = Part
			end
		end
		local IndividualFullBodyPartsDataFromData, _, IndividualFullBodyPartsDataFromData3 = BoundsCalculatorModule.calculateIndividualFullBodyPartsDataFromData(Parts, p2.renderMeshesData)
		
		if not IndividualFullBodyPartsDataFromData then
			p1:fetchError("Failed to calculate full body part bounds")
			
			return
		end
		local v1 = nil
		
		for _, Value in List do
			local MeshBottom = getMeshBottom(IndividualFullBodyPartsDataFromData3, Value)
			
			if MeshBottom and (v1 == nil or MeshBottom < v1) then
				v1 = MeshBottom
			end
		end
		if v1 == nil then return end
		local Number: number? = tonumber(game:GetFastString("UGCValidateMaxMeshBelowFeet"))
		
		for _, PartName in PartNames do
			local MeshBottom = getMeshBottom(IndividualFullBodyPartsDataFromData3, PartName)
			
			if MeshBottom ~= nil then
				local v2 = v1 - MeshBottom
				
				if Number < v2 then
					p1:fail(ErrorSourceStringsModule.Keys.NoMeshBelowFeet_PartBelowFeet, {
						partName = PartName,
						distance = string.format("%.2f", v2),
						maxDistance = string.format("%.2f", Number)
					}, Parts[PartName])
				end
			end
		end
	end
}