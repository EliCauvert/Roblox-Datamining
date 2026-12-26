-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local InlineRichText = script:FindFirstAncestor("InlineRichText")
local Parent = InlineRichText.Parent
local NewResult = require(InlineRichText.Logger):new(script.Name)
local _ = require(InlineRichText.Types)
local CryoModule = require(Parent.Cryo)

return function(p1, p2)
	-- upvalues: NewResult (copy), CryoModule (copy)
	local InlineCustomRenderer = p2.inlineCustomRenderers[p1.name]
	
	if InlineCustomRenderer and typeof(InlineCustomRenderer) == "function" then
		return InlineCustomRenderer(p1, CryoModule.Dictionary.join(p2, { nodeProps = p2.nodeProps[p1.name] or {} }))
	else
		NewResult:warning(`Node {p1.name}: No custom renderer found. For custom tags, you must provide a renderer function in the renderers prop`)
		
		return {}
	end
end