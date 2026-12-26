-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local InlineRichText = script:FindFirstAncestor("InlineRichText")
local Parent = InlineRichText.Parent
local LinkTypeModule = require(InlineRichText.Enums.LinkType)
local Default = require(Parent.LinkingProtocol).LinkingProtocol.default
local List = {
	{
		isLinkType = function(Text: string): boolean
			return string.match(Text, "^https://") ~= nil
		end,
		type = LinkTypeModule.Http
	},
	{
		isLinkType = function(p1)
			-- upvalues: Default (copy)
			local v1, v2 = Default:isURLRegistered(p1):await()
			
			return v1 and v2
		end,
		type = LinkTypeModule.LinkingProtocolRegistered
	},
	{
		isLinkType = function(_): boolean
			return true
		end,
		type = LinkTypeModule.Default
	}
}

return function(p1)
	-- upvalues: List (copy), LinkTypeModule (copy)
	for _, Value in List do
		if Value.isLinkType(p1) then
			return Value.type
		end
	end
	return LinkTypeModule.Default
end