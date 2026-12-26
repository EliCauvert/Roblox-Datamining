-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local PlainTextContentModelModule = require(script.Parent.Parent.ContentKinds.PlainText.PlainTextContentModel)

return {
	fromText = function(p1)
		-- upvalues: PlainTextContentModelModule (copy)
		return PlainTextContentModelModule.fromText(p1)
	end
}