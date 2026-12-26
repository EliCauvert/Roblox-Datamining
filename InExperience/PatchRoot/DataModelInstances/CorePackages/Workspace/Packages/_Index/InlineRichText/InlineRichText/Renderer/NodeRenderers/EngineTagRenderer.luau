-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local InlineRichText = script:FindFirstAncestor("InlineRichText")
local CryoModule = require(InlineRichText.Parent.Cryo)
local _ = require(InlineRichText.Types)

return function(p1, p2)
	-- upvalues: CryoModule (copy)
	local Data = { name = p1.name, attributes = p1.attributes }
	
	return CryoModule.List.map(p2.processChildren(p1, p2), function(p3)
		-- upvalues: CryoModule (upval), Data (copy)
		return {
			text = p3.text,
			engineTags = CryoModule.List.join(p3.engineTags, { Data })
		}
	end)
end