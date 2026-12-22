local Squads = script:FindFirstAncestor("Squads")
local Parent = Squads.Parent
local DelayWhileActiveModule = require(Parent.AppLifecycle.delayWhileActive)
local SquadsConstantsModule = require(Squads.SquadsConstants)
local DeviceIdsModule = require(Parent.Data.DeviceIds)
local EncodeJsonModule = require(Parent.HttpClient.encodeJson)
local TryJsonDecodeFunction = require(Parent.HttpClient.codecs).tryJsonDecode
local LogModule = require(Squads.Log)
local HostFlagsModule = require(Parent.PlatformFlags.hostFlags)
local PromiseModule = require(Parent.Promise)
local SquadsRequestsModule = require(Squads.Generated.SquadsRequests)
local SquadsAnalyticsModule = require(Squads.SquadsAnalytics)
local ShowDialogModule = require(Squads.showDialog)

local function encodeMembers(Members)
	-- upvalues: EncodeJsonModule (copy)
	local List = {}
	local Members1 = Members or {}
	for _, value in Members1 do
		table.insert(List, value.userId)
	end
	return EncodeJsonModule(List)
end

local function _(p1)
	local Number: number? = tonumber(if type(p1) == "table" then p1.retryAfterSeconds else nil)
	
	return if Number == nil or Number <= 0 then nil else Number
end

return function(p1)
	-- upvalues: DeviceIdsModule (copy), PromiseModule (copy), encodeMembers (copy), SquadsRequestsModule (copy), SquadsConstantsModule (copy), HostFlagsModule (copy), LogModule (copy), SquadsAnalyticsModule (copy), DelayWhileActiveModule (copy), TryJsonDecodeFunction (copy), ShowDialogModule (copy)
	local Host = p1.host
	local NewDeviceIds = DeviceIdsModule.create(Host)
	local Party = p1.party
	local Invite = p1.invite
	local Callback: (() -> ())? = nil
	
	local function run(p2, p3)
		-- upvalues: Party (copy), PromiseModule (upval), encodeMembers (upval), NewDeviceIds (copy), Callback (ref), Invite (copy), SquadsRequestsModule (upval), SquadsConstantsModule (upval), HostFlagsModule (upval), LogModule (upval), SquadsAnalyticsModule (upval), DelayWhileActiveModule (upval), TryJsonDecodeFunction (upval), ShowDialogModule (upval), Host (copy)
		local Party1 = Party.getParty(false)
		
		if Party1 == nil then
			return PromiseModule.resolve(nil)
		end
		local SquadId = Party1.squadId
		local ParentChannelId = Party1.parentChannelId
		local Members = Party1.members or {}
		local EncodeMembersResult = encodeMembers(Members)
		local Number: number? = tonumber(p2.rootPlaceId)
		local HttpService = game:GetService("HttpService")
		local BrowserTrackerIdResult = NewDeviceIds.browserTrackerId() or ""
		
		if Callback then
			Callback()
			Callback = nil
		end
		Invite.setIsInvitePending(true)
		
		return SquadsRequestsModule.CreateExperienceInvite({
			membershipEntityId = SquadId,
			placeId = p2.rootPlaceId,
			requestId = HttpService:GenerateGUID(false),
			voteIdentifier = BrowserTrackerIdResult,
			source = p2.source or SquadsConstantsModule.INVITE_SOURCE_DEFAULT,
			inviteType = if HostFlagsModule().FFlagEnablePrivatePartyStartJoin2 then p2.inviteType or SquadsConstantsModule.INVITE_TYPE_PUBLIC_SERVER else nil
		}):andThen(function(Result)
			-- upvalues: LogModule (upval), SquadsAnalyticsModule (upval), Party (upval), ParentChannelId (copy), Number (copy), EncodeMembersResult (copy), Members (copy), Callback (upval), DelayWhileActiveModule (upval), Invite (upval)
			local ExperienceInviteId = if type(Result) == "table" then Result.experienceInviteId else nil
			LogModule.debug(`Create experience invite success. ExperienceInviteId: {tostring(ExperienceInviteId)}`)
			SquadsAnalyticsModule.sendSquadExperienceInviteApiCall(Party.getPartyId(false), {
				isSuccess = true,
				parentChannelId = ParentChannelId,
				experienceInviteId = ExperienceInviteId,
				invitationPlaceId = Number,
				squadMembers = EncodeMembersResult,
				squadMembersCount = #Members
			})
			Callback = DelayWhileActiveModule(2, function()
				-- upvalues: Callback (upval), Invite (upval)
				Callback = nil
				Invite.setIsInvitePending(false)
			end)
			
			return ExperienceInviteId
		end):catch(function(Err)
			-- upvalues: Invite (upval), TryJsonDecodeFunction (upval), SquadsAnalyticsModule (upval), Party (upval), ParentChannelId (copy), Number (copy), EncodeMembersResult (copy), Members (copy), SquadId (copy), ShowDialogModule (upval), Host (upval), SquadsConstantsModule (upval), p3 (copy)
			Invite.setIsInvitePending(false)
			local Err1 = if type(Err) == "table" then Err else nil
			local ResponseCode = if Err1 == nil then nil else Err1.responseCode
			local Response = if Err1 == nil then nil else Err1.response
			local TryJsonDecodeResult = if Response == nil or type(Response.responseBody) ~= "string" then nil else TryJsonDecodeFunction(Response.responseBody)
			SquadsAnalyticsModule.sendSquadExperienceInviteApiCall(Party.getPartyId(false), {
				isSuccess = false,
				parentChannelId = ParentChannelId,
				errorMessage = if type(TryJsonDecodeResult) == "table" then TryJsonDecodeResult.errorType else nil,
				errorType = if ResponseCode == nil then nil else tostring(ResponseCode),
				invitationPlaceId = Number,
				squadMembers = EncodeMembersResult,
				squadMembersCount = #Members
			})
			
			if ResponseCode == 409 then
				local Number1: number? = tonumber(if type(TryJsonDecodeResult) == "table" then TryJsonDecodeResult.retryAfterSeconds else nil)
				local Number2 = if Number1 == nil or Number1 <= 0 then nil else Number1
				
				if Number2 == nil then
					ShowDialogModule(Host, Party, SquadsConstantsModule.DIALOG_INVITED_TO_EXPERIENCE, p3)
				else
					Invite.block(SquadId, Number2)
				end
			else
				ShowDialogModule(Host, Party, SquadsConstantsModule.DIALOG_ERROR, nil)
			end
			return nil
		end)
	end
	
	local function create(p2)
		-- upvalues: run (copy), create (copy)
		return run(p2, function()
			-- upvalues: create (upval), p2 (copy)
			create(p2)
		end)
	end
	
	return create
end