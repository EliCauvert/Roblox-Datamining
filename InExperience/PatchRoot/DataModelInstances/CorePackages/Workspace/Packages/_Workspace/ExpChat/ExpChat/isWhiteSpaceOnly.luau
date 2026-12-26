-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local Label = Instance.new("TextLabel")
Label.RichText = true

local function getContentText(Text) --[[ Line: 5 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: Label (copy)
	Label.Text = Text
	
	return Label.ContentText
end

return function(p1): boolean
	-- upvalues: Label (copy), getContentText (copy)
	return string.find(getContentText(p1), "%S") == nil
end