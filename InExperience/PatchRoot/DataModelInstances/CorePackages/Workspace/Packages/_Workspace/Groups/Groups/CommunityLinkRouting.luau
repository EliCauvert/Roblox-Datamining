local Groups = script:FindFirstAncestor("Groups")
local Parent = Groups.Parent
local AppPage = require(Parent.RobloxAppEnums).AppPage
local _ = require(Parent.NavigationRodux)
local UrlBase = require(Parent.UrlBuilder).UrlBase
local CommunityListRoutingModule = require(Groups.CommunityListRouting)

local function _(p1)
	-- upvalues: CommunityListRoutingModule (copy)
	return CommunityListRoutingModule.isValidGroupId(p1) and CommunityListRoutingModule.getShouldUseLuaCommunityList()
end

local _ = function(p1)
	local v1 = if p1 then p1[#p1] else nil
	
	if v1 then
		return v1, v1[#v1]
	else
		return v1, nil
	end
end

local _ = function(GroupId)
	-- upvalues: AppPage (copy)
	return {
		name = AppPage.Groups,
		extraProps = {
			expandedBranch = "posts",
			enterFrom = "direct",
			groupId = GroupId
		}
	}
end

local _ = function(GroupId, Source, OnClose)
	-- upvalues: AppPage (copy)
	return {
		name = AppPage.Groups,
		extraProps = {
			enterFrom = "direct",
			groupId = GroupId,
			source = Source,
			onClose = OnClose
		}
	}
end

local _ = function(p1)
	local Detail: string = p1.detail
	
	return if type(Detail) == "string" and string.match(string.lower(Detail), "^https?://") then Detail else nil
end

local function getWebViewCommunity(Text: string)
	if Text == nil then
		return nil, nil
	else
		local Lowered = string.lower(Text)
		local Match: string? = string.match(Lowered, "^[^#?]*")
		
		return string.match(Match, "/communities/(%d+)") or string.match(Match, "/groups/(%d+)"), string.match(Lowered, "#.*")
	end
end

local function replaceWebView(p1, Text1: string, p2)
	-- upvalues: AppPage (copy)
	local Detail: string = p1[#p1].detail
	local Text = if type(Detail) == "string" and string.match(string.lower(Detail), "^https?://") then Detail else nil
	
	return if Text and string.lower(Text) == string.lower(Text1) then {} else p2.routePagesOverCurrentHistory({ history = { (table.move(p1, 1, #p1 - 1, 1, {})) } }, { p2.communityWebPage(Text1) }, AppPage.Home)
end

local _ = function(Text: string): boolean
	local FoundAt: number? = string.find(Text, "#!")
	
	if FoundAt == nil then
		return false
	else
		local Match: string? = string.match(string.lower((string.sub(Text, FoundAt + 2))), "^/([^/?#]*)")
		
		return Match == "forums" or Match == "announcements"
	end
end

return {
	openFromWebView = function(GroupId, Text: string, p1, p2, p3)
		-- upvalues: getWebViewCommunity (copy), UrlBase (copy), replaceWebView (copy), CommunityListRoutingModule (copy), AppPage (copy)
		local v1 = if p2 then p2[#p2] else nil
		local v2 = if v1 then v1[#v1] else nil
		
		if v1 == nil or v2 == nil or not p3.isWebViewPage(v2) or next(p1) ~= nil then
			return nil
		end
		local Detail: string = v2.detail
		local Detail1 = if type(Detail) == "string" and string.match(string.lower(Detail), "^https?://") then Detail else nil
		local WebViewCommunity, WebViewCommunity2 = getWebViewCommunity(Detail1)
		local IsWebViewCommunityMatch = WebViewCommunity == GroupId
		local CommunitiesName: string = `{UrlBase.new("www")}/communities/{GroupId}{Text}`
		
		if IsWebViewCommunityMatch and WebViewCommunity2 and WebViewCommunity2 ~= "#!/about" and not string.find(Text, "#", 1, true) then
			return replaceWebView(v1, CommunitiesName .. WebViewCommunity2, p3)
		end
		if not CommunityListRoutingModule.isValidGroupId(GroupId) or not CommunityListRoutingModule.getShouldUseLuaCommunityList() then
			return replaceWebView(v1, `{string.match(CommunitiesName, "^[^#]*")}#!/`, p3)
		end
		local v3 = v1[#v1 - 1]
		local Detail1_1 = nil
		
		if IsWebViewCommunityMatch then
			if v3 and p3.isWebViewPage(v3) then
				local Detail2: string = v3.detail
				Detail1_1 = if type(Detail2) == "string" and string.match(string.lower(Detail2), "^https?://") then Detail2 else nil
			else
				Detail1_1 = nil
			end
		else
			Detail1_1 = Detail1 or CommunitiesName
		end
		if not v3 or v3.name ~= AppPage.Groups then
			return p3.routePagesOverCurrentHistory({
				history = {
					if IsWebViewCommunityMatch then table.move(v1, 1, #v1 - 1, 1, {}) else v1
				}
			}, {
				{
					name = AppPage.Groups,
					extraProps = {
						enterFrom = "direct",
						onClose = nil,
						groupId = GroupId,
						source = Detail1_1
					}
				}
			}, AppPage.Home)
		end
		local MoveResult = table.move(v1, 1, #v1 - 2, 1, {})
		
		if #MoveResult == 0 then
			table.insert(MoveResult, { name = AppPage.Home })
		end
		table.insert(MoveResult, {
			name = AppPage.Groups,
			extraProps = {
				enterFrom = "direct",
				groupId = GroupId,
				source = Detail1_1,
				onClose = if v3.extraProps then v3.extraProps.onClose else nil
			}
		})
		
		return { MoveResult }
	end,
	openTabOverCommunities = function(GroupId, Text: string, p4, History, p5)
		-- upvalues: AppPage (copy), CommunityListRoutingModule (copy)
		local HistoryEntry = if History then History[#History] else nil
		local HistoryEntry1 = if HistoryEntry then HistoryEntry[#HistoryEntry] else nil
		
		if History and HistoryEntry1 and HistoryEntry1.name == AppPage.Groups then
			return p5.routePagesOverCurrentHistory({ history = History }, { p5.communityWebPage(p4) }, AppPage.Home)
		end
		local FoundAt: number? = string.find(Text, "#!")
		local IsForums = nil
		
		if FoundAt == nil then
			IsForums = false
		else
			local Match: string? = string.match(string.lower((string.sub(Text, FoundAt + 2))), "^/([^/?#]*)")
			IsForums = Match == "forums" or Match == "announcements"
		end
		if IsForums and (CommunityListRoutingModule.isValidGroupId(GroupId) and CommunityListRoutingModule.getShouldUseLuaCommunityList()) then
			return {
				{
					{ name = AppPage.Home },
					{
						name = AppPage.Groups,
						extraProps = {
							expandedBranch = "posts",
							enterFrom = "direct",
							groupId = GroupId
						}
					},
					p5.communityWebPage(p4)
				}
			}
		else
			return nil
		end
	end,
	openFromGroupLink = function(GroupId, p4, p5, p6, p7)
		-- upvalues: CommunityListRoutingModule (copy), AppPage (copy)
		if GroupId == nil or (not CommunityListRoutingModule.isValidGroupId(GroupId) or not CommunityListRoutingModule.getShouldUseLuaCommunityList()) then
			return nil
		else
			return if p5 then {
				{ { name = AppPage.Home } },
				{
					{ name = AppPage.Home },
					{
						name = AppPage.Groups,
						extraProps = {
							expandedBranch = "posts",
							enterFrom = "direct",
							groupId = GroupId
						}
					},
					p7.communityWebPage(p4)
				}
			} else {
				{ { name = AppPage.Home } },
				{
					{ name = AppPage.Home },
					{
						name = AppPage.Groups,
						extraProps = {
							enterFrom = "direct",
							onClose = nil,
							groupId = GroupId,
							source = if p6 and p6 ~= "" then p6 else nil
						}
					}
				}
			}
		end
	end
}