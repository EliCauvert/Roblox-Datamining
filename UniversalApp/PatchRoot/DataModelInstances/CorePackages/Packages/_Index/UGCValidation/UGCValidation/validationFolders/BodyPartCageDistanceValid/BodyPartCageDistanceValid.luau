-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.4ms ]]

local UGCValidationService = game:GetService("UGCValidationService")
local Parent = script.Parent.Parent.Parent
local _ = require(Parent.util.Types)
local ValidationEnumsModule = require(Parent.validationSystem.ValidationEnums)
local ErrorSourceStringsModule = require(Parent.validationSystem.ErrorSourceStrings)
local AssetCalculatorModule = require(Parent.util.AssetCalculator)
local GetFStringUGCValidationMaxCageDistanceModule = require(Parent.flags.GetFStringUGCValidationMaxCageDistance)

return {
	categories = { ValidationEnumsModule.UploadCategory.FULL_BODY },
	requiredData = {
		ValidationEnumsModule.SharedDataMember.renderMeshesData,
		ValidationEnumsModule.SharedDataMember.outerCagesData
	},
	expectedFailures = {},
	run = function(p1, p2)
		-- upvalues: AssetCalculatorModule (copy), UGCValidationService (copy), GetFStringUGCValidationMaxCageDistanceModule (copy), ErrorSourceStringsModule (copy)
		local T = {}
		
		for _, Child in p2.rootInstance:GetChildren() do
			T[Child.Name] = Child
		end
		if next(T) == nil then return end
		local AllTransformsForFullBody = AssetCalculatorModule.calculateAllTransformsForFullBody(T)
		local List = {}
		
		for Name, Value in T do
			local RenderMeshes = p2.renderMeshesData[Name]
			local OuterCages = p2.outerCagesData[Name]
			
			if RenderMeshes ~= nil and OuterCages ~= nil then
				table.insert(List, {
					renderMesh = RenderMeshes.editable,
					outerCage = OuterCages.editable,
					renderMeshTransform = AllTransformsForFullBody[Name],
					outerCageLocalTransform = OuterCages.origin,
					scale = Value.Size / RenderMeshes.originalSize,
					name = Name
				})
			end
		end
		if #List == 0 then return end
		local BodyMaxCageDistance, BodyMaxCageDistance2 = UGCValidationService:CalculateBodyMaxCageDistance(List)
		
		if GetFStringUGCValidationMaxCageDistanceModule.asNumber() < BodyMaxCageDistance then
			p1:fail(ErrorSourceStringsModule.Keys.BodyPartCageDistanceValid_TooFar, {
				partName = BodyMaxCageDistance2,
				distance = string.format("%.2f", BodyMaxCageDistance),
				maxDistance = GetFStringUGCValidationMaxCageDistanceModule.asString()
			})
		end
	end
}