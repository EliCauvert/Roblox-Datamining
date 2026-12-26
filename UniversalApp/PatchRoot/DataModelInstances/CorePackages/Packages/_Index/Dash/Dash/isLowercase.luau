-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local AssertEqualModule = require(script.Parent.assertEqual)

return function(Text: string): boolean
	-- upvalues: AssertEqualModule (copy)
	AssertEqualModule(#Text > 0, true, "Attempted to call Dash.isLowercase with an empty string")
	local Segment: string = Text:sub(1, 1)
	
	return Segment == Segment:lower()
end