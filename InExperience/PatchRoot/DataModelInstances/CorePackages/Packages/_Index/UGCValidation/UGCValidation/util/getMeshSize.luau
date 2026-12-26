-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local UGCValidationService = game:GetService("UGCValidationService")
local _ = require(script.Parent.Parent.util.Types)

return function(p1): Vector3
	-- upvalues: UGCValidationService (copy)
	local EditableMeshVerts = UGCValidationService:GetEditableMeshVerts(p1.editableMesh)
	local Smallest = math.huge
	local Largest = -math.huge
	local Smallest1 = math.huge
	local Largest1 = -math.huge
	local Smallest2 = math.huge
	local Largest2 = -math.huge
	
	for i = 1, #EditableMeshVerts do
		local EditableMeshVert = EditableMeshVerts[i]
		Smallest = math.min(Smallest, EditableMeshVert.X)
		Smallest1 = math.min(Smallest1, EditableMeshVert.Y)
		Smallest2 = math.min(Smallest2, EditableMeshVert.Z)
		Largest = math.max(Largest, EditableMeshVert.X)
		Largest1 = math.max(Largest1, EditableMeshVert.Y)
		Largest2 = math.max(Largest2, EditableMeshVert.Z)
	end
	return (Vector3.new(Largest - Smallest, Largest1 - Smallest1, Largest2 - Smallest2))
end