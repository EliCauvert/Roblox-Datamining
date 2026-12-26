-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local EventNamesModule = require(script.Parent.EventNames)
local EnumsModule = require(script.Parent.Parent.Enums)
local Contexts = EnumsModule.Contexts
local EventTypes = EnumsModule.EventTypes
local SubPages = EnumsModule.SubPages
local Pages = EnumsModule.Pages
local BtnValuesModule = require(script.Parent.BtnValues)

local function Uid(p1): string
	return (tostring(p1))
end

return {
	[EventNamesModule.HomePage_Carousel_LuaProfile] = {
		context = Contexts.HomePage,
		eventType = EventTypes.ButtonClick,
		additionalInfo = {
			btn = BtnValuesModule.PlayerProfile,
			subpage = SubPages.PeekView,
			page = Pages.PlayerProfile
		},
		formatRulesForAdditionalInfo = { uid = Uid }
	},
	[EventNamesModule.HomePage_Carousel_FriendsLanding] = {
		context = Contexts.HomePage,
		eventType = EventTypes.ButtonClick,
		additionalInfo = { btn = BtnValuesModule.FriendsLanding },
		formatRulesForAdditionalInfo = { uid = Uid }
	},
	[EventNamesModule.MorePage_FriendsLanding] = {
		context = Contexts.HomePage,
		eventType = EventTypes.ButtonClick,
		additionalInfo = { btn = BtnValuesModule.FriendsLanding },
		formatRulesForAdditionalInfo = { uid = Uid }
	}
}