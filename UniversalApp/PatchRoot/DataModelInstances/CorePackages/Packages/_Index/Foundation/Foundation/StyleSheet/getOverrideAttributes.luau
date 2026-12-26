-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.2ms ]]

local Foundation = script:FindFirstAncestor("Foundation")
local _ = require(Foundation.Enums.ColorMode)
local _ = require(Foundation.Enums.Device)
local _ = require(Foundation.Enums.ThemeName)
local TokenProcessingUtilitiesModule = require(Foundation.Providers.Style.Tokens.TokenProcessingUtilities)
local TokensModule = require(Foundation.Providers.Style.Tokens)

local function tokenPathToAttributeBase(Text: string)
	return Text:gsub("%.", ""):gsub("_", "")
end

local function emitLeafAttributes(p1, Key, ResolveTokenOverrideResult)
	-- upvalues: emitLeafAttributes (copy)
	if type(ResolveTokenOverrideResult) ~= "table" then
		p1[Key] = ResolveTokenOverrideResult
		
		return
	end
	for i, Value in ResolveTokenOverrideResult do
		emitLeafAttributes(p1, Key .. tostring(i), Value)
	end
end

return function(p2, p3, p4, List)
	-- upvalues: TokensModule (copy), TokenProcessingUtilitiesModule (copy), emitLeafAttributes (copy)
	local T = {}
	
	if not List or not next(List) then
		return T
	end
	local Tokens = TokensModule.getTokens(p3, p4, 1, nil, p2)
	
	for Text, Value in List do
		local ResolveTokenOverrideResult = TokenProcessingUtilitiesModule.resolveTokenOverride(Tokens, Text, Value)
		
		if ResolveTokenOverrideResult ~= nil then
			emitLeafAttributes(T, Text:gsub("%.", ""):gsub("_", ""), ResolveTokenOverrideResult)
		end
	end
	return T
end