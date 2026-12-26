-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local Parent = script.Parent.Parent
local ConstantsModule = require(Parent.Constants)
local _ = require(Parent.util.Types)
local GetEditableMeshFromContextModule = require(Parent.util.getEditableMeshFromContext)

local function getContent(Object, InnerCage)
	-- upvalues: ConstantsModule (copy)
	if InnerCage == ConstantsModule.MESH_CONTENT_TYPE.RENDER_MESH then
		assert(Object:IsA("MeshPart"), "Only MESH_TYPE.RENDER_MESH is only supported for MeshPart")
		
		return Object.MeshId
	elseif InnerCage == ConstantsModule.MESH_CONTENT_TYPE.OUTER_CAGE then
		assert(Object:IsA("BaseWrap"), "Only MESH_TYPE.OUTER_CAGE is only supported for BaseWrap")
		
		return Object.CageMeshId
	elseif InnerCage ~= ConstantsModule.MESH_CONTENT_TYPE.INNER_CAGE then
		error("No valid mesh content type was provided")
	else
		assert(Object:IsA("WrapLayer"), "Only MESH_TYPE.INNER_CAGE is only supported for WrapLayer")
		
		return Object.ReferenceMeshId
	end
end

return function(Object, p1, p2)
	-- upvalues: getContent (copy), ConstantsModule (copy), GetEditableMeshFromContextModule (copy)
	local Content = getContent(Object, p1)
	local FullName = Object:GetFullName()
	local MeshContentTypeToFieldNameEntry = ConstantsModule.MESH_CONTENT_TYPE_TO_FIELD_NAME[p1]
	local EditableMeshFromContextModule, EditableMeshFromContextModule2 = GetEditableMeshFromContextModule(Object, MeshContentTypeToFieldNameEntry, p2)
	
	if EditableMeshFromContextModule then
		return true, nil, {
			fullName = FullName,
			fieldName = MeshContentTypeToFieldNameEntry,
			contentId = Content,
			context = Object.ClassName,
			editableMesh = EditableMeshFromContextModule2
		}
	else
		return false, {
			string.format("Mesh for '%s' failed to load. Make sure the mesh exists and try again.", FullName)
		}
	end
end