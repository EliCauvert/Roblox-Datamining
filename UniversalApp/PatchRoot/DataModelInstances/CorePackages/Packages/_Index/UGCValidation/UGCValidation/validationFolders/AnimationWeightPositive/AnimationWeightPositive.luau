-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local Parent = script.Parent.Parent.Parent
local _ = require(Parent.util.Types)
local ValidationEnumsModule = require(Parent.validationSystem.ValidationEnums)
local ErrorSourceStringsModule = require(Parent.validationSystem.ErrorSourceStrings)

return {
	categories = { ValidationEnumsModule.UploadCategory.ANIMATION },
	requiredData = {
		ValidationEnumsModule.SharedDataMember.rootInstance,
		ValidationEnumsModule.SharedDataMember.uploadEnum
	},
	expectedFailures = {},
	prereqTests = {
		ValidationEnumsModule.ValidationModule.ExpectedRootSchema
	},
	run = function(p1, p2)
		-- upvalues: ErrorSourceStringsModule (copy)
		if p2.uploadEnum.assetType ~= Enum.AssetType.IdleAnimation then return end
		for _, NumberValue in p2.rootInstance:GetDescendants() do
			if NumberValue:IsA("NumberValue") and NumberValue.Name == "Weight" then
				local Value: number = NumberValue.Value
				
				if Value <= 0 then
					p1:fail(ErrorSourceStringsModule.Keys.Animation_WeightNotPositive, {
						animationName = if NumberValue.Parent then NumberValue.Parent:GetFullName() else "Unknown",
						weight = tostring(Value)
					})
				end
			end
		end
	end
}