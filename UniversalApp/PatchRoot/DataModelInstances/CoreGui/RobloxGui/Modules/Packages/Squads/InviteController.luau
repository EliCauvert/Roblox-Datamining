local Squads = script:FindFirstAncestor("Squads")
local Parent = Squads.Parent
local SquadsConstantsModule = require(Squads.SquadsConstants)
local LogModule = require(Squads.Log)
local DelayWhileActiveModule = require(Parent.AppLifecycle.delayWhileActive)
local HostFlagsModule = require(Parent.PlatformFlags.hostFlags)
local PollModule = require(Parent.Poller.poll)
local SubscribeModule = require(Parent.Realtime.subscribe)
local SquadsRequestsModule = require(Squads.Generated.SquadsRequests)
local SignalsModule = require(Parent.Signals)
local SquadsAnalyticsModule = require(Squads.SquadsAnalytics)
local TryJsonDecodeFunction = require(Parent.HttpClient.codecs).tryJsonDecode
local CreateGateModule = require(Squads.createGate)
local DeviceIdsModule = require(Parent.Data.DeviceIds)

return function(p1)
	-- upvalues: DeviceIdsModule (copy), CreateGateModule (copy), SignalsModule (copy), SquadsConstantsModule (copy), SquadsRequestsModule (copy), LogModule (copy), SquadsAnalyticsModule (copy), TryJsonDecodeFunction (copy), DelayWhileActiveModule (copy), HostFlagsModule (copy), PollModule (copy), SubscribeModule (copy)
	local Host = p1.host
	local Party = p1.party
	local Invite = p1.invite
	local Toast = p1.toast
	local NewDeviceIds = DeviceIdsModule.create(Host)
	local GateModule = CreateGateModule(Host)
	local Computed = SignalsModule.createComputed(function(p2): boolean
		-- upvalues: GateModule (copy), Party (copy)
		return GateModule(p2) and not Party.getIsFrozen(p2)
	end)
	
	local function getVoteOf(p2, UserId)
		-- upvalues: SquadsConstantsModule (upval), NewDeviceIds (copy)
		if p2 ~= nil and p2.model ~= nil then
			local BrowserTrackerIdResult = NewDeviceIds.browserTrackerId() or ""
			local Votes = p2.model.votes or {}
			for _, vote in Votes do
				if vote.userId == UserId then
					return vote.voteType, vote.voteIdentifier ~= nil and vote.voteIdentifier ~= "" and vote.voteIdentifier ~= BrowserTrackerIdResult
				end
			end
			return SquadsConstantsModule.VOTE_NO_VOTE, false
		elseif p2 == nil or p2.notification == nil or not p2.notification.isInviter then
			return SquadsConstantsModule.VOTE_INVALID, false
		else
			return SquadsConstantsModule.VOTE_ACCEPT, false
		end
	end
	
	local function mount()
		-- upvalues: Invite (copy), Host (copy), SignalsModule (upval), getVoteOf (copy), Toast (copy), SquadsRequestsModule (upval), LogModule (upval), Party (copy), NewDeviceIds (copy), SquadsAnalyticsModule (upval), TryJsonDecodeFunction (upval), SquadsConstantsModule (upval), DelayWhileActiveModule (upval), HostFlagsModule (upval), p1 (copy), PollModule (upval), SubscribeModule (upval)
		local List = {}
		
		local function _(p3)
			-- upvalues: List (copy)
			table.insert(List, p3)
		end
		
		local GetCurrentInviteFunction = Invite.getCurrentInvite
		
		local function v26(p3)
			-- upvalues: Host (upval)
			return Host.identity.userId(p3)
		end
		
		local Computed = SignalsModule.createComputed(function(p3)
			-- upvalues: getVoteOf (upval), GetCurrentInviteFunction (copy), v26 (copy)
			return (getVoteOf(GetCurrentInviteFunction(p3), v26(p3)))
		end)
		local Computed1 = SignalsModule.createComputed(function(p3)
			-- upvalues: getVoteOf (upval), GetCurrentInviteFunction (copy), v26 (copy)
			local _, VoteOf2 = getVoteOf(GetCurrentInviteFunction(p3), v26(p3))
			
			return VoteOf2
		end)
		local Flag = false
		
		local _ = function(p3, p4)
			-- upvalues: Invite (upval), Flag (ref), Toast (upval)
			Invite.dismissInvite(p3)
			Flag = false
			
			if p4 then
				Toast.dismiss(p3)
			end
		end
		
		local function getInviteRequest(ExperienceInviteId, MembershipEntityId)
			-- upvalues: SquadsRequestsModule (upval), Invite (upval), LogModule (upval)
			SquadsRequestsModule.GetExperienceInvite({
				experienceInviteId = ExperienceInviteId,
				membershipEntityId = MembershipEntityId
			}):andThen(function(Result)
				-- upvalues: Invite (upval)
				Invite.updateInvite(Result)
			end):catch(function(Err)
				-- upvalues: LogModule (upval), ExperienceInviteId (copy), MembershipEntityId (copy)
				LogModule.warning(`Error getting experience invite. Error: {LogModule.httpError(Err)}, ExperienceInviteId: {ExperienceInviteId}, MembershipEntityId: {MembershipEntityId}`)
			end)
		end
		
		local function vote(ExperienceInviteId, VoteType, MembershipEntityId)
			-- upvalues: Party (upval), SquadsRequestsModule (upval), NewDeviceIds (upval), LogModule (upval), Invite (upval), SquadsAnalyticsModule (upval), TryJsonDecodeFunction (upval)
			local ParentChannelId = Party.getParentChannelId(false)
			SquadsRequestsModule.VoteForExperienceInvite({
				experienceInviteId = ExperienceInviteId,
				membershipEntityId = MembershipEntityId,
				voteIdentifier = NewDeviceIds.browserTrackerId() or "",
				voteType = VoteType
			}):andThen(function(Result)
				-- upvalues: LogModule (upval), ExperienceInviteId (copy), Invite (upval), SquadsAnalyticsModule (upval), Party (upval), ParentChannelId (copy), VoteType (copy)
				LogModule.debug(`Vote experience invite success. ExperienceInviteId: {ExperienceInviteId}`)
				Invite.updateInvite(Result)
				SquadsAnalyticsModule.sendSquadVoteApiCall(Party.getPartyId(false), {
					isSuccess = true,
					parentChannelId = ParentChannelId,
					experienceInviteId = ExperienceInviteId,
					voteType = VoteType
				})
			end):catch(function(Err)
				-- upvalues: TryJsonDecodeFunction (upval), SquadsAnalyticsModule (upval), Party (upval), ParentChannelId (copy), ExperienceInviteId (copy), VoteType (copy), LogModule (upval), MembershipEntityId (copy)
				local Err1 = if type(Err) == "table" then Err else nil
				local ResponseCode = if Err1 == nil then nil else Err1.responseCode
				local Response = if Err1 == nil then nil else Err1.response
				local TryJsonDecodeResult = if Response == nil or type(Response.responseBody) ~= "string" then nil else TryJsonDecodeFunction(Response.responseBody)
				SquadsAnalyticsModule.sendSquadVoteApiCall(Party.getPartyId(false), {
					isSuccess = false,
					parentChannelId = ParentChannelId,
					experienceInviteId = ExperienceInviteId,
					voteType = VoteType,
					errorMessage = if type(TryJsonDecodeResult) == "table" then TryJsonDecodeResult.errorType else nil,
					errorType = if ResponseCode == nil then nil else tostring(ResponseCode)
				})
				LogModule.warning(`Error voting for experience invite. Error: {LogModule.httpError(Err)}, ExperienceInviteId: {ExperienceInviteId}, MembershipEntityId: {MembershipEntityId}, VoteType: {VoteType}`)
			end)
		end
		
		local function toastAction(ExperienceInviteId, ToastAction)
			-- upvalues: SquadsAnalyticsModule (upval), Party (upval), SquadsConstantsModule (upval)
			SquadsAnalyticsModule.sendSquadToastActions(Party.getPartyId(false), {
				parentChannelId = Party.getParentChannelId(false),
				experienceInviteId = ExperienceInviteId,
				toastAction = ToastAction,
				toastType = SquadsConstantsModule.TOAST_TYPE_EXPERIENCE_INVITE
			})
		end
		
		local function logStateChange(JoinAttemptId, p3)
			-- upvalues: GetCurrentInviteFunction (copy), SquadsAnalyticsModule (upval), Party (upval)
			local P22 = p3 or GetCurrentInviteFunction(false)
			local Model = if P22 then P22.model else nil
			SquadsAnalyticsModule.sendSquadExperienceInviteStateChange(Party.getPartyId(false), {
				experienceInviteId = if Model then Model.experienceInviteId else "",
				invitationGameInstanceId = if Model and Model.experienceDetail then Model.experienceDetail.gameInstanceId else "",
				invitationPlaceId = if Model and Model.experienceDetail then Model.experienceDetail.placeId else 0,
				inviterId = if Model then Model.inviterId else 0,
				inviteState = if Model then Model.state else "",
				parentChannelId = Party.getParentChannelId(false),
				joinAttemptId = JoinAttemptId
			})
		end
		
		local Callback = nil
		table.insert(List, function()
			-- upvalues: Callback (ref)
			if Callback then
				Callback()
				Callback = nil
			end
		end)
		table.insert(List, (SignalsModule.createEffect(function(p3)
			-- upvalues: Callback (ref), GetCurrentInviteFunction (copy), DelayWhileActiveModule (upval), HostFlagsModule (upval), Invite (upval), Flag (ref), Toast (upval)
			if Callback then
				Callback()
				Callback = nil
			end
			local CurrentInvite = GetCurrentInviteFunction(p3)
			
			if CurrentInvite ~= nil and CurrentInvite.notification ~= nil then
				local NotificationId = CurrentInvite.notification.notificationId
				Callback = DelayWhileActiveModule(HostFlagsModule().FIntSquadExperienceInviteTimeoutSeconds, function()
					-- upvalues: Callback (upval), NotificationId (copy), Invite (upval), Flag (upval), Toast (upval)
					Callback = nil
					Invite.dismissInvite(NotificationId)
					Flag = false
					Toast.dismiss(NotificationId)
				end)
				
				return
			end
		end)))
		local Callback1 = nil
		table.insert(List, function()
			-- upvalues: Callback1 (ref)
			if Callback1 then
				Callback1()
				Callback1 = nil
			end
		end)
		local NotificationId = nil
		local v1 = nil
		table.insert(List, (SignalsModule.createEffect(function(p3)
			-- upvalues: GetCurrentInviteFunction (copy), Host (upval), Party (upval), Callback1 (ref), NotificationId (ref), v1 (ref), Flag (ref), Computed (copy), SquadsConstantsModule (upval), HostFlagsModule (upval), LogModule (upval), DelayWhileActiveModule (upval), Invite (upval), Toast (upval), logStateChange (copy), p1 (upval)
			local CurrentInvite = GetCurrentInviteFunction(p3)
			local UserIdResult = Host.identity.userId(p3)
			Party.getParentChannelId(p3)
			
			if Callback1 then
				local Notification = if CurrentInvite == nil then nil else CurrentInvite.notification
				
				if Notification == nil or Notification.notificationId ~= NotificationId or UserIdResult ~= v1 then
					if Callback1 then
						Callback1()
						Callback1 = nil
					end
					Flag = false
				end
			end
			if CurrentInvite == nil or Computed(p3) ~= SquadsConstantsModule.VOTE_ACCEPT or Flag then return end
			local Model = CurrentInvite.model
			local Notification = CurrentInvite.notification
			
			if Model == nil or Notification == nil or Model.state ~= SquadsConstantsModule.INVITE_STATE_RESERVATION_SUCCESSFUL then return end
			local ExperienceDetail = Model.experienceDetail
			
			if ExperienceDetail == nil or ExperienceDetail.placeId == nil then return end
			local IsInviteTypeMatch: boolean = if HostFlagsModule().FFlagEnablePrivatePartyAcceptInvite then Model.inviteType == SquadsConstantsModule.INVITE_TYPE_PRIVATE_PARTY_SERVER else false
			
			if IsInviteTypeMatch or ExperienceDetail.gameInstanceId ~= nil then
				Flag = true
				local PlaceId = ExperienceDetail.placeId
				local GameInstanceId = ExperienceDetail.gameInstanceId
				LogModule.debug(`Launching experience. GameInstanceId: {tostring(GameInstanceId)}, PlaceId: {PlaceId}`)
				NotificationId = Notification.notificationId
				v1 = UserIdResult
				Callback1 = DelayWhileActiveModule(1, function()
					-- upvalues: Callback1 (upval), CurrentInvite (copy), Notification (copy), Invite (upval), Flag (upval), Toast (upval), logStateChange (upval), p1 (upval), PlaceId (copy), GameInstanceId (copy), SquadsConstantsModule (upval), IsInviteTypeMatch (copy)
					Callback1 = nil
					local NotificationId = Notification.notificationId
					Invite.dismissInvite(NotificationId)
					Flag = false
					Toast.dismiss(NotificationId)
					local Guid = game:GetService("HttpService"):GenerateGUID(false)
					logStateChange(Guid, CurrentInvite)
					p1.launchExperience({
						placeId = PlaceId,
						gameInstanceId = GameInstanceId,
						joinAttemptOrigin = SquadsConstantsModule.JOIN_ORIGIN_UNIVERSAL_APP,
						joinAttemptId = Guid,
						isPrivateParty = IsInviteTypeMatch
					})
				end)
				
				return
			else
				LogModule.warning("Game instance id should exist.")
			end
		end)))
		table.insert(List, PollModule({
			host = Host,
			run = function()
				-- upvalues: GetCurrentInviteFunction (copy), getInviteRequest (copy)
				local CurrentInvite = GetCurrentInviteFunction(false)
				
				if CurrentInvite ~= nil and CurrentInvite.notification ~= nil then
					getInviteRequest(CurrentInvite.notification.experienceInviteId, CurrentInvite.notification.membershipEntityId)
				end
			end,
			gate = SignalsModule.createComputed(function(p3): boolean
				-- upvalues: GetCurrentInviteFunction (copy), SquadsConstantsModule (upval)
				local CurrentInvite = GetCurrentInviteFunction(p3)
				
				if CurrentInvite == nil then
					return false
				else
					local Model = CurrentInvite.model
					
					return Model == nil or (Model.state == SquadsConstantsModule.INVITE_STATE_ACTIVE or Model.state == SquadsConstantsModule.INVITE_STATE_RESERVING)
				end
			end),
			key = GetCurrentInviteFunction,
			interval = function(_)
				-- upvalues: HostFlagsModule (upval)
				return HostFlagsModule().FIntSquadExperienceInvitePollingIntervalSeconds
			end
		}).stop)
		table.insert(List, (SignalsModule.createEffect(function(p3)
			-- upvalues: GetCurrentInviteFunction (copy), Party (upval), Computed1 (copy), Invite (upval), Flag (ref), Toast (upval)
			local CurrentInvite = GetCurrentInviteFunction(p3)
			local PartyId = Party.getPartyId(p3)
			local ComputedResult = Computed1(p3)
			
			if CurrentInvite ~= nil and CurrentInvite.notification ~= nil and ((PartyId or "") ~= CurrentInvite.notification.membershipEntityId or ComputedResult) then
				local NotificationId = CurrentInvite.notification.notificationId
				Invite.dismissInvite(NotificationId)
				Flag = false
				Toast.dismiss(NotificationId)
			end
		end)))
		local Computed2 = SignalsModule.createComputed(function(p3): string
			-- upvalues: GetCurrentInviteFunction (copy), Party (upval)
			local CurrentInvite = GetCurrentInviteFunction(p3)
			local Model = if CurrentInvite then CurrentInvite.model else nil
			
			if Model == nil then
				return ""
			else
				local ExperienceDetail = Model.experienceDetail
				
				return table.concat({
					tostring(Model.experienceInviteId),
					tostring(if ExperienceDetail then ExperienceDetail.gameInstanceId else nil),
					tostring(if ExperienceDetail then ExperienceDetail.placeId else nil),
					tostring(Model.inviterId), tostring(Model.state),
					(tostring(Party.getParentChannelId(p3)))
				}, "|")
			end
		end)
		table.insert(List, (SignalsModule.createEffect(function(p3)
			-- upvalues: Computed2 (copy), GetCurrentInviteFunction (copy), SquadsConstantsModule (upval), logStateChange (copy)
			Computed2(p3)
			local CurrentInvite = GetCurrentInviteFunction(false)
			local Model = if CurrentInvite then CurrentInvite.model else nil
			
			if Model == nil then return end
			if Model.state == SquadsConstantsModule.INVITE_STATE_ACTIVE or Model.state == SquadsConstantsModule.INVITE_STATE_CANCELLED or Model.state == SquadsConstantsModule.INVITE_STATE_INITIALIZING or Model.state == SquadsConstantsModule.INVITE_STATE_INVALID or Model.state == SquadsConstantsModule.INVITE_STATE_RESERVING or Model.state == SquadsConstantsModule.INVITE_STATE_RESERVATION_FAILED then
				logStateChange(nil)
			end
		end)))
		table.insert(List, (SignalsModule.createEffect(function(p3)
			-- upvalues: GetCurrentInviteFunction (copy), Computed (copy), Host (upval), Party (upval), LogModule (upval), SquadsConstantsModule (upval), Toast (upval), Invite (upval), Flag (ref), toastAction (copy)
			local CurrentInvite = GetCurrentInviteFunction(p3)
			local ComputedResult = Computed(p3)
			local UserIdResult = Host.identity.userId(p3)
			Party.getParentChannelId(p3)
			
			if CurrentInvite ~= nil and CurrentInvite.model ~= nil then
				LogModule.debug(`Current experience invite updated: {LogModule.serialize(CurrentInvite.model)}`)
			end
			if CurrentInvite == nil or CurrentInvite.model == nil or CurrentInvite.notification == nil then return end
			local Model = CurrentInvite.model
			local NotificationId = CurrentInvite.notification.notificationId
			local State = Model.state
			
			if Model.inviterId ~= UserIdResult then
				local IsComputedResultMatch: boolean = ComputedResult == SquadsConstantsModule.VOTE_INVALID or ComputedResult == SquadsConstantsModule.VOTE_NO_VOTE
				local IsComputedResultMatch1: boolean = ComputedResult == SquadsConstantsModule.VOTE_DECLINE or ComputedResult == SquadsConstantsModule.VOTE_DISMISS
				
				if State == SquadsConstantsModule.INVITE_STATE_ACTIVE then
					if IsComputedResultMatch then
						if Model.totalSpots <= Model.spotsTaken then
							toastAction(Model.experienceInviteId, SquadsConstantsModule.TOAST_EXP_INV_SLOTS_FULL)
							Toast.updateState(NotificationId, SquadsConstantsModule.TOAST_STATE_SLOTS_FULL)
							
							return
						end
					elseif ComputedResult == SquadsConstantsModule.VOTE_ACCEPT then
						Toast.updateState(NotificationId, SquadsConstantsModule.TOAST_STATE_WAITING)
						
						return
					else
						if IsComputedResultMatch1 then
							Invite.dismissInvite(NotificationId)
							Flag = false
							Toast.dismiss(NotificationId)
							
							return
						end
					end
				elseif State == SquadsConstantsModule.INVITE_STATE_RESERVING or State == SquadsConstantsModule.INVITE_STATE_RESERVATION_SUCCESSFUL then
					if IsComputedResultMatch then
						toastAction(Model.experienceInviteId, SquadsConstantsModule.TOAST_EXP_INV_EXPIRED)
						Toast.updateState(NotificationId, SquadsConstantsModule.TOAST_STATE_EXPIRED)
						
						return
					end
					if ComputedResult == SquadsConstantsModule.VOTE_ACCEPT then
						Toast.updateState(NotificationId, SquadsConstantsModule.TOAST_STATE_WAITING)
						
						return
					end
					if IsComputedResultMatch1 then
						Invite.dismissInvite(NotificationId)
						Flag = false
						Toast.dismiss(NotificationId)
						
						return
					end
				elseif State == SquadsConstantsModule.INVITE_STATE_CANCELLED then
					Toast.updateState(NotificationId, SquadsConstantsModule.TOAST_STATE_CANCELLED)
					
					return
				else
					Invite.dismissInvite(NotificationId)
					Flag = false
					Toast.dismiss(NotificationId)
					
					if State ~= SquadsConstantsModule.INVITE_STATE_RESERVATION_FAILED then
						LogModule.warning(`Inviter unexpected squad experience invite state: {tostring(State)}`)
					end
				end
				return
			elseif State == SquadsConstantsModule.INVITE_STATE_ACTIVE then
				if Model.spotsTaken > 1 then
					Toast.updateState(NotificationId, `{Model.spotsTaken}SpotsFilled`)
					
					return
				end
			elseif State == SquadsConstantsModule.INVITE_STATE_RESERVING or State == SquadsConstantsModule.INVITE_STATE_RESERVATION_SUCCESSFUL then
				Toast.updateState(NotificationId, SquadsConstantsModule.TOAST_STATE_LAUNCHING)
				
				return
			else
				Invite.dismissInvite(NotificationId)
				Flag = false
				Toast.dismiss(NotificationId)
				
				if State ~= SquadsConstantsModule.INVITE_STATE_CANCELLED and State ~= SquadsConstantsModule.INVITE_STATE_RESERVATION_FAILED then
					LogModule.warning(`Invitee unexpected squad experience invite state: {tostring(State)}`)
				end
			end
		end)))
		table.insert(List, (SubscribeModule(SquadsConstantsModule.INVITE_REALTIME_NAMESPACE, {
			onEvent = function(p3)
				-- upvalues: LogModule (upval), Invite (upval)
				LogModule.debug(`Experience invite RTN received. Detail: {LogModule.serialize(p3)}`)
				Invite.updateInvite(p3)
			end
		})))
		table.insert(List, (Toast.onDismiss(SquadsConstantsModule.TOAST_NOTIFICATION_TYPE_INVITE, function(NotificationId)
			-- upvalues: GetCurrentInviteFunction (copy), Computed (copy), SquadsConstantsModule (upval), Invite (upval), Flag (ref), toastAction (copy), vote (copy)
			local CurrentInvite = GetCurrentInviteFunction(false)
			
			if CurrentInvite == nil or CurrentInvite.notification == nil or CurrentInvite.notification.notificationId ~= NotificationId then return end
			local ComputedResult = Computed(false)
			
			if ComputedResult ~= SquadsConstantsModule.VOTE_ACCEPT then
				Invite.dismissInvite(NotificationId)
				Flag = false
			end
			local State = if CurrentInvite.model then CurrentInvite.model.state else nil
			
			if (State == nil or State == SquadsConstantsModule.INVITE_STATE_ACTIVE) and (ComputedResult == SquadsConstantsModule.VOTE_INVALID or ComputedResult == SquadsConstantsModule.VOTE_NO_VOTE) then
				toastAction(CurrentInvite.notification.experienceInviteId, SquadsConstantsModule.TOAST_EXP_INV_DISMISS)
				vote(CurrentInvite.notification.experienceInviteId, SquadsConstantsModule.VOTE_DISMISS, CurrentInvite.notification.membershipEntityId)
			end
		end)))
		table.insert(List, (Toast.onReceive(SquadsConstantsModule.TOAST_NOTIFICATION_TYPE_INVITE, function(p3)
			-- upvalues: Host (upval), TryJsonDecodeFunction (upval), Invite (upval)
			if Host.identity.userId(false) == nil then return end
			local TryJsonDecodeResult = if type(p3.lifecycleData) == "string" then TryJsonDecodeFunction(p3.lifecycleData) else nil
			
			if type(TryJsonDecodeResult) == "table" then
				Invite.receiveInvite({
					experienceInviteId = TryJsonDecodeResult.experienceInviteId,
					membershipEntityId = TryJsonDecodeResult.membershipEntityId,
					notificationId = p3.notificationId,
					isInviter = TryJsonDecodeResult.isInviter
				})
			end
		end)))
		table.insert(List, (Toast.onTimerElapsed(SquadsConstantsModule.TOAST_NOTIFICATION_TYPE_INVITE, function(p3)
			-- upvalues: GetCurrentInviteFunction (copy), TryJsonDecodeFunction (upval), Invite (upval), Toast (upval), SquadsConstantsModule (upval), Computed (copy)
			local CurrentInvite = GetCurrentInviteFunction(false)
			local TryJsonDecodeResult = if type(p3.parameters) == "string" then TryJsonDecodeFunction(p3.parameters) else nil
			
			if CurrentInvite ~= nil then
				local State = if CurrentInvite.model then CurrentInvite.model.state else nil
				local ComputedResult = Computed(false)
				
				if (State == nil or State == SquadsConstantsModule.INVITE_STATE_ACTIVE) and (ComputedResult == SquadsConstantsModule.VOTE_INVALID or ComputedResult == SquadsConstantsModule.VOTE_NO_VOTE) then
					Toast.updateState(p3.notificationId, SquadsConstantsModule.TOAST_STATE_EXPIRED)
				end
				return
			elseif type(TryJsonDecodeResult) == "table" then
				Invite.receiveInvite({
					experienceInviteId = TryJsonDecodeResult.experienceInviteId,
					membershipEntityId = TryJsonDecodeResult.membershipEntityId,
					notificationId = p3.notificationId,
					isInviter = TryJsonDecodeResult.isInviter
				})
				Toast.updateState(p3.notificationId, SquadsConstantsModule.TOAST_STATE_EXPIRED)
			end
		end)))
		table.insert(List, (Toast.onUserAction(SquadsConstantsModule.TOAST_NOTIFICATION_TYPE_INVITE, function(p3)
			-- upvalues: TryJsonDecodeFunction (upval), GetCurrentInviteFunction (copy), Invite (upval), SquadsConstantsModule (upval), toastAction (copy), vote (copy)
			if p3.userActionType ~= "click" or type(p3.parameters) ~= "string" then return end
			local TryJsonDecodeResult = TryJsonDecodeFunction(p3.parameters)
			
			if type(TryJsonDecodeResult) ~= "table" then return end
			if GetCurrentInviteFunction(false) == nil then
				Invite.receiveInvite({
					experienceInviteId = TryJsonDecodeResult.experienceInviteId,
					membershipEntityId = TryJsonDecodeResult.membershipEntityId,
					notificationId = p3.notificationId,
					isInviter = TryJsonDecodeResult.isInviter
				})
			end
			local ExperienceInviteId = TryJsonDecodeResult.experienceInviteId
			local MembershipEntityId = TryJsonDecodeResult.membershipEntityId
			
			if p3.eventName == SquadsConstantsModule.TOAST_EVENT_ACCEPT then
				toastAction(ExperienceInviteId, SquadsConstantsModule.TOAST_EXP_INV_ACCEPT)
				vote(ExperienceInviteId, SquadsConstantsModule.VOTE_ACCEPT, MembershipEntityId)
				
				return
			end
			if p3.eventName == SquadsConstantsModule.TOAST_EVENT_DECLINE then
				toastAction(ExperienceInviteId, SquadsConstantsModule.TOAST_EXP_INV_DECLINE)
				vote(ExperienceInviteId, SquadsConstantsModule.VOTE_DECLINE, MembershipEntityId)
				
				return
			end
			if p3.eventName == SquadsConstantsModule.TOAST_EVENT_CANCEL then
				toastAction(ExperienceInviteId, SquadsConstantsModule.TOAST_EXP_INV_CANCEL)
				vote(ExperienceInviteId, SquadsConstantsModule.VOTE_CANCEL, MembershipEntityId)
			end
		end)))
		table.insert(List, (Toast.onShown(SquadsConstantsModule.TOAST_NOTIFICATION_TYPE_INVITE, function(p3)
			-- upvalues: TryJsonDecodeFunction (upval), SquadsAnalyticsModule (upval), Host (upval)
			if p3.isUpdate or type(p3.firstButtonParameters) ~= "string" then return end
			local TryJsonDecodeResult = TryJsonDecodeFunction(p3.firstButtonParameters)
			
			if type(TryJsonDecodeResult) == "table" then
				SquadsAnalyticsModule.sendSquadExperienceInviteImpression({
					experienceInviteId = TryJsonDecodeResult.experienceInviteId,
					notificationId = p3.id,
					clientTimestamp = math.floor(Host.clock.wallTimeMillis() / 1000)
				})
			end
		end)))
		
		return function()
			-- upvalues: List (copy)
			for i = #List, 1, -1 do
				List[i]()
			end
		end
	end
	
	return {
		start = function()
			-- upvalues: SignalsModule (upval), Computed (copy), mount (copy), Invite (copy), Party (copy)
			local Callback = nil
			local Effect = SignalsModule.createEffect(function(p3)
				-- upvalues: Computed (upval), Callback (ref), mount (upval)
				local ComputedResult = Computed(p3)
				
				if ComputedResult and Callback == nil then
					Callback = mount()
					
					return
				end
				if not ComputedResult and Callback ~= nil then
					Callback()
					Callback = nil
				end
			end)
			local Effect1 = SignalsModule.createEffect(function(p3)
				-- upvalues: Invite (upval), Party (upval)
				local CurrentInvite = Invite.getCurrentInvite(p3)
				
				if CurrentInvite ~= nil and CurrentInvite.notification ~= nil and Party.getIsFrozen(p3) then
					Invite.dismissInvite(CurrentInvite.notification.notificationId)
				end
			end)
			
			return function()
				-- upvalues: Effect1 (copy), Effect (copy), Callback (ref)
				Effect1()
				Effect()
				
				if Callback ~= nil then
					Callback()
					Callback = nil
				end
			end
		end
	}
end