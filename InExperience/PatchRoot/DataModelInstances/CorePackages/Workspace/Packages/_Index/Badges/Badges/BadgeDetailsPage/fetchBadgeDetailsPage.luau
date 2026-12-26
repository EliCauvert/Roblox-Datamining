-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.5ms ]]

local Players = game:GetService("Players")
local Badges = script:FindFirstAncestor("Badges")
local Parent = Badges.Parent
local AppPage = require(Parent.RobloxAppEnums).AppPage
local SduiSharedUtilitiesModule = require(Parent.SduiSharedUtilities)
local SduiResponseType = SduiSharedUtilitiesModule.SduiResponseType
local GetSduiApiStoreFunction = SduiSharedUtilitiesModule.getSduiApiStore
local GetBadgeDetailsPageKeyModule = require(script.Parent.getBadgeDetailsPageKey)

local function getLocalPlayerUserId() --[[ Line: 12 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: Players (copy)
	local LocalPlayer = Players.LocalPlayer
	
	if LocalPlayer then
		local UserId: number = LocalPlayer.UserId
		
		return if UserId <= 0 then nil else tostring(UserId)
	else
		return nil
	end
end

return function(p1, LoadTimer)
	-- upvalues: Players (copy), Parent (copy), Badges (copy), SduiSharedUtilitiesModule (copy), GetSduiApiStoreFunction (copy), SduiResponseType (copy), AppPage (copy), GetBadgeDetailsPageKeyModule (copy), getLocalPlayerUserId (copy)
	local LocalPlayerUserId = getLocalPlayerUserId()
	local ServiceContractsProtoModule = require(Parent.ServiceContractsProto)
	local BadgeDetailsPage = ServiceContractsProtoModule.apppageplatform.badges.badge_details_page
	local SduiApiStorePostConfigContentType = SduiSharedUtilitiesModule.SduiApiStorePostConfigContentType
	local SduiCapabilities = SduiSharedUtilitiesModule.SduiCapabilities
	local Url = require(Badges.BadgesSeeAllPage.getBadgeDetailsPostUrl)()
	local NewResult = BadgeDetailsPage.BadgeDetailsPageRequest.new({
		badge_id = tonumber(p1),
		user_id = if LocalPlayerUserId then tonumber(LocalPlayerUserId) else nil,
		page_entry_format = ServiceContractsProtoModule.apppageplatform.shared.page_entry_content.PageEntryFormat.toNumber("PAGE_ENTRY_FORMAT_UNIVERSAL"),
		client_capabilities = SduiCapabilities.buildClientCapabilities()
	})
	GetSduiApiStoreFunction().fetchIfNeeded({
		responseType = SduiResponseType.Protobuf,
		url = Url,
		surfaceKey = AppPage.BadgeDetails,
		configKey = GetBadgeDetailsPageKeyModule(p1),
		loadTimer = LoadTimer,
		apiProto = BadgeDetailsPage.BadgeDetailsPageV2Response,
		postConfig = {
			contentType = SduiApiStorePostConfigContentType.Proto,
			protoMessage = BadgeDetailsPage.BadgeDetailsPageRequest,
			body = NewResult
		}
	})
end