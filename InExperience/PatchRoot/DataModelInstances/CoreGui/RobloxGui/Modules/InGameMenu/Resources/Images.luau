-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local ArgCheckModule = require(game:GetService("CorePackages").Workspace.Packages.ArgCheck)
local Module = {}

for i, Value in pairs((require(script.Parent.GetImageSetData)((game:GetService("GuiService"):GetResolutionScale())))) do
	ArgCheckModule.isType(Value, "table", "value")
	local T = {}
	
	for i1, Value1 in pairs(Value) do
		if i1 == "ImageSet" then
			T.Image = string.format("rbxasset://textures/ui/ImageSet/%s.png", Value1)
		else
			T[i1] = Value1
		end
	end
	Module[i] = T
end
setmetatable(Module, {
	__index = function(_, p1)
		error(("%q is not a valid member of Images"):format((tostring(p1))), 2)
	end
})

return Module