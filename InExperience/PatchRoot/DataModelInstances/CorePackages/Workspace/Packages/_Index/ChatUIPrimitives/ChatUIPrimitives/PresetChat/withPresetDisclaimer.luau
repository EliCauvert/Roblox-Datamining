-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.2ms ]]

local _ = require(script:FindFirstAncestor("ChatUIPrimitives").UniversalMessage.Types)

local function hasPreset(p1): boolean
	for _, Category in p1.categories do
		for _, Item in Category.items do
			if Item.content.kind == "preset" then
				return true
			end
		end
	end
	return false
end

return function(List, Callback)
	-- upvalues: hasPreset (copy)
	local List1 = {}
	
	for _, Value in List do
		if Value.footerText == nil and hasPreset(Value) then
			Value = table.clone(Value)
			Value.footerText = Callback("Feature.Chat.PresetChat.Disclaimer")
		end
		table.insert(List1, Value)
	end
	return List1
end