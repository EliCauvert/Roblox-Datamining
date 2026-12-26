-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local Parent = script.Parent.Parent
local ConstantsModule = require(Parent.Constants)
local _ = require(Parent.util.Types)
local CreateIndividualBodyPartSchemaModule = require(Parent.util.createIndividualBodyPartSchema)

return function(p1, p2, p3)
	-- upvalues: ConstantsModule (copy), CreateIndividualBodyPartSchemaModule (copy)
	local Data = { ClassName = "Folder", Name = { p2 }, _children = {} }
	
	for SubPart in pairs(ConstantsModule.ASSET_TYPE_INFO[p1].subParts) do
		table.insert(Data._children, (CreateIndividualBodyPartSchemaModule(p1, SubPart, p3)))
	end
	return Data
end