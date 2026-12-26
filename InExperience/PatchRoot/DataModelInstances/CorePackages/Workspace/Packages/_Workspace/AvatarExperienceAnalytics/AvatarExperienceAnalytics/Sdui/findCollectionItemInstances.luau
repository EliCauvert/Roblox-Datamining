-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local Parent = script:FindFirstAncestor("AvatarExperienceAnalytics").Parent
local CollectionService = game:GetService("CollectionService")
local ItemIndex = require(Parent.Impressions).Constants.ItemIndex

return function(Tag)
	-- upvalues: CollectionService (copy), ItemIndex (copy)
	local Guis = {}
	
	if not Tag then
		return Guis
	end
	for _, Gui in CollectionService:GetTagged(Tag) do
		if Gui:IsA("GuiObject") then
			local Attribute = Gui:GetAttribute(ItemIndex)
			
			if typeof(Attribute) == "number" then
				Guis[Attribute] = Gui
			end
		end
	end
	return Guis
end