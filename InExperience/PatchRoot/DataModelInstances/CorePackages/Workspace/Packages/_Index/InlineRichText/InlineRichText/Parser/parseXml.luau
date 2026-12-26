-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local InlineRichText = script:FindFirstAncestor("InlineRichText")
local _ = require(InlineRichText.Types)
local CryoModule = require(InlineRichText.Parent.Cryo)
local TokenizeModule = require(script.Parent.tokenize)
local BuildTreeModule = require(script.Parent.buildTree)
local DefaultParserOptionsModule = require(script.Parent.DefaultParserOptions)

return function(p1, p2)
	-- upvalues: TokenizeModule (copy), BuildTreeModule (copy), CryoModule (copy), DefaultParserOptionsModule (copy)
	return pcall(function()
		-- upvalues: TokenizeModule (upval), p1 (copy), BuildTreeModule (upval), CryoModule (upval), DefaultParserOptionsModule (upval), p2 (copy)
		return BuildTreeModule(TokenizeModule(p1), {
			TagConfigurations = CryoModule.Dictionary.join(DefaultParserOptionsModule.TagConfigurations, p2 and p2.TagConfigurations or {}),
			TagAliases = CryoModule.Dictionary.join(DefaultParserOptionsModule.TagAliases, p2 and p2.TagAliases or {})
		})
	end)
end