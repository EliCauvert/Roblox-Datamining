-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local Parent = script.Parent.Parent
local _ = require(Parent.util.Types)
local CreateIndividualBodyPartSchemaModule = require(Parent.util.createIndividualBodyPartSchema)

return function(p1)
	-- upvalues: CreateIndividualBodyPartSchemaModule (copy)
	local Head = CreateIndividualBodyPartSchemaModule(Enum.AssetType.DynamicHead, "Head", p1)
	table.insert(Head._children, { ClassName = "FaceControls", Name = { "FaceControls" } })
	
	return Head
end