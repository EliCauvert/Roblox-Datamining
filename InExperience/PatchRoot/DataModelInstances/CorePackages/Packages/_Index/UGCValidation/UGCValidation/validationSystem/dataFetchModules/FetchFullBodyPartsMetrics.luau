-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.3ms ]]

local Parent = script.Parent.Parent.Parent
local _ = require(Parent.util.Types)
local ValidationEnumsModule = require(Parent.validationSystem.ValidationEnums)
local BoundsCalculatorModule = require(Parent.util.BoundsCalculator)

return {
	getData = function(p1)
		-- upvalues: ValidationEnumsModule (copy), BoundsCalculatorModule (copy)
		local RootInstance = p1.rootInstance
		local RenderMeshesData = p1.renderMeshesData
		
		if not RenderMeshesData then
			return {}
		end
		local Parts = {}
		
		for _, Part in RootInstance:GetChildren() do
			if Part:IsA("MeshPart") then
				Parts[Part.Name] = Part
			end
		end
		local EditableMeshes = {}
		
		for ChildName, Value in RenderMeshesData do
			local Child = RootInstance:FindFirstChild(ChildName, true)
			
			if Child and Value.editable then
				EditableMeshes[Child] = { MeshId = { created = false, instance = Value.editable } }
			end
		end
		local IndividualFullBodyPartsData, _, IndividualFullBodyPartsData3 = BoundsCalculatorModule.calculateIndividualFullBodyPartsData(Parts, {
			isServer = p1.consumerConfig.consumerEnv == ValidationEnumsModule.ConsumerEnv.Backend,
			editableMeshes = EditableMeshes
		}, nil, false)
		
		return if IndividualFullBodyPartsData then IndividualFullBodyPartsData3 else {}
	end
}