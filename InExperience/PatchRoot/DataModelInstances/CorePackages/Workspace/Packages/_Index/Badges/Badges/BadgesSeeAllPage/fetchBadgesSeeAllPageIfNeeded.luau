-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.0ms ]]

local Badges = script:FindFirstAncestor("Badges")
local Parent = Badges.Parent
local AppPage = require(Parent.RobloxAppEnums).AppPage
local SduiSharedUtilitiesModule = require(Parent.SduiSharedUtilities)
local SduiResponseType = SduiSharedUtilitiesModule.SduiResponseType
local GetSduiApiStoreFunction = SduiSharedUtilitiesModule.getSduiApiStore
local GetBadgesSeeAllPageKeyModule = require(Badges.BadgesSeeAllPage.getBadgesSeeAllPageKey)

return function(p1, LoadTimer, p2)
	-- upvalues: GetBadgesSeeAllPageKeyModule (copy), Parent (copy), Badges (copy), SduiSharedUtilitiesModule (copy), GetSduiApiStoreFunction (copy), SduiResponseType (copy), AppPage (copy)
	local BadgesSeeAllPageKeyModule = GetBadgesSeeAllPageKeyModule(p1)
	local ServiceContractsProtoModule = require(Parent.ServiceContractsProto)
	local BadgesSeeAll = ServiceContractsProtoModule.apppageplatform.badges.badges_see_all
	local GetBadgesSeeAllPostUrlModule = require(Badges.BadgesSeeAllPage.getBadgesSeeAllPostUrl)
	local BadgesSeeAllPageConstantsModule = require(Badges.BadgesSeeAllPage.BadgesSeeAllPageConstants)
	local SduiApiStorePostConfigContentType = SduiSharedUtilitiesModule.SduiApiStorePostConfigContentType
	local SduiCapabilities = SduiSharedUtilitiesModule.SduiCapabilities
	local BadgesSeeAllPostUrlModule = GetBadgesSeeAllPostUrlModule()
	local PageEntryFormat = ServiceContractsProtoModule.apppageplatform.shared.page_entry_content.PageEntryFormat
	
	local function buildBody(p3)
		-- upvalues: BadgesSeeAll (copy), p1 (copy), BadgesSeeAllPageConstantsModule (copy), PageEntryFormat (copy), SduiCapabilities (copy)
		return (BadgesSeeAll.BadgesSeeAllRequest.new({
			universe_id = tonumber(p1),
			cursor = if p3 and p3 ~= "" then p3 else nil,
			page_size = BadgesSeeAllPageConstantsModule.RequestPageSize,
			page_entry_format = PageEntryFormat.toNumber("PAGE_ENTRY_FORMAT_UNIVERSAL"),
			client_capabilities = SduiCapabilities.buildClientCapabilities()
		}))
	end
	
	local function nextCursor(p3) --[[ Line: 44 | Recovered 2 calls inlined by the compiler ]]
		local NextCursor = p3 and (p3.pagination and p3.pagination.next_cursor)
		
		return if NextCursor and NextCursor ~= "" then NextCursor else nil
	end
	
	GetSduiApiStoreFunction().fetchIfNeeded({
		responseType = SduiResponseType.Protobuf,
		url = BadgesSeeAllPostUrlModule,
		surfaceKey = AppPage.BadgesSeeAll,
		configKey = BadgesSeeAllPageKeyModule,
		loadTimer = LoadTimer,
		apiProto = BadgesSeeAll.BadgesSeeAllV2Response,
		postConfig = {
			contentType = SduiApiStorePostConfigContentType.Proto,
			protoMessage = BadgesSeeAll.BadgesSeeAllRequest,
			body = buildBody(nil)
		},
		buildNextPageUrl = function(p3)
			-- upvalues: BadgesSeeAllPostUrlModule (copy), nextCursor (copy)
			local NextCursorResult = nextCursor(p3)
			
			return if NextCursorResult then BadgesSeeAllPostUrlModule else nil
		end,
		buildNextPagePostBody = function(p3)
			-- upvalues: buildBody (copy), nextCursor (copy)
			local NextCursorResult = nextCursor(p3)
			
			return if NextCursorResult then buildBody(NextCursorResult) else nil
		end
	}, p2)
	
	return BadgesSeeAllPostUrlModule
end