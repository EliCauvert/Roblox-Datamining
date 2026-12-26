-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local _ = require(script:FindFirstAncestor("ChatUIPrimitives").Parent.Foundation)

return function(p1, p2)
	local Emphasis = p2.LightMode.Content.Emphasis
	local Emphasis1 = p2.DarkMode.Content.Emphasis
	local Success, Result = pcall(function()
		-- upvalues: p1 (copy), Emphasis (copy), Emphasis1 (copy)
		return p1:GetContrastingColor(Emphasis.Color3, Emphasis1.Color3)
	end)
	
	return if Success and Result == Emphasis.Color3 then Emphasis else Emphasis1
end