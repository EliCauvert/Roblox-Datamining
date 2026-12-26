-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local _ = require(script:FindFirstAncestor("BuildExperience").Stores.BuildLibrary.createBuildLibraryStore)
local _ = require(script.Parent.LibraryTypes)

return {
	fromItems = function(List, p1)
		local List1 = {}
		
		for _, Value in { "Model", "Image", "Sound" } do
			for _, Value1 in List do
				if Value1.kind == Value then
					table.insert(List1, {
						key = if Value == "Model" then "Models" elseif Value == "Image" then "Images" else "Sounds",
						title = if Value == "Model" then p1.model elseif Value == "Image" then p1.image else p1.sound,
						itemKind = Value1.kind
					})
					break
				end
			end
		end
		return List1
	end
}