-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.2ms ]]

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local ReactModule = require(Parent.React)
local EnumsModule = require(ProfilePlatform.Common.Enums)
local FFlagTrustedFriendStarEnabled = require(Parent.SharedFlags).FFlagTrustedFriendStarEnabled
local SectionsModule = require(script.Parent.Sections)
local Data = {
	description = SectionsModule.AboutDescription,
	socialLinks = SectionsModule.SocialLinks,
	nameHistory = SectionsModule.NameHistory,
	joinDateTime = SectionsModule.JoinYear
}
local List = {
	"description",
	"socialLinks",
	"nameHistory",
	"joinDateTime"
}
local List1 = { "description" }

return function(p1, Contact, Name)
	-- upvalues: EnumsModule (copy), List1 (copy), List (copy), Data (copy), ReactModule (copy), FFlagTrustedFriendStarEnabled (copy)
	local Elements = {}
	
	for LayoutOrder, Value in ipairs(if Contact == EnumsModule.ProfileTypes.Contact then List1 else List) do
		local Entry = Data[Value]
		local v1 = p1[Value]
		
		if Entry then
			table.insert(Elements, ReactModule.createElement(Entry, {
				layoutOrder = LayoutOrder,
				[Value] = v1,
				name = Name,
				isUserProfile = if FFlagTrustedFriendStarEnabled then Contact == EnumsModule.ProfileTypes.User else nil
			}))
		end
	end
	return Elements
end