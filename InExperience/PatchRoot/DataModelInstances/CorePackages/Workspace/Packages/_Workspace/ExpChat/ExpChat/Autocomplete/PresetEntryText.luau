-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local GetPresetIconRichTextFunction = require(script:FindFirstAncestor("ExpChat").Parent.ExpChatShared).getPresetIconRichText

local function getIconSuffix(p1): string --[[ Line: 16 | Recovered 2 calls inlined by the compiler ]]
	-- upvalues: GetPresetIconRichTextFunction (copy)
	return ` {GetPresetIconRichTextFunction(p1)}`
end

return {
	decorate = function(Text, p1): string
		-- upvalues: GetPresetIconRichTextFunction (copy), getIconSuffix (copy)
		return Text .. getIconSuffix(p1)
	end,
	undecorate = function(Text: string, p1): string
		-- upvalues: GetPresetIconRichTextFunction (copy), getIconSuffix (copy)
		local IconSuffix: string = getIconSuffix(p1)
		
		return if string.sub(Text, -#IconSuffix) == IconSuffix then string.sub(Text, 1, #Text - #IconSuffix) else Text
	end
}