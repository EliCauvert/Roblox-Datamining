-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local Foundation = script:FindFirstAncestor("Foundation")
local BuilderIconsModule = require(Foundation.Parent.BuilderIcons)
local IsBuilderIconModule = require(Foundation.Utility.isBuilderIcon)

return function(Label)
	-- upvalues: IsBuilderIconModule (copy), BuilderIconsModule (copy)
	return if pcall(function()
		-- upvalues: Label (copy)
		return Label.Text
	end) and IsBuilderIconModule(Label.Text) then if Label.FontFace.Weight == Enum.FontWeight.Bold then BuilderIconsModule.IconVariant.Filled else BuilderIconsModule.IconVariant.Regular else nil
end