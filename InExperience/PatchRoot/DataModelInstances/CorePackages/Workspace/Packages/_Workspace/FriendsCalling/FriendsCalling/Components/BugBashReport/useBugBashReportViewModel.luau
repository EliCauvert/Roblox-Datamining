-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 4.1ms ]]

local FriendsCalling = script:FindFirstAncestor("FriendsCalling")
local Parent = FriendsCalling.Parent
local Players = game:GetService("Players")
local ReactModule = require(Parent.React)
local SignalsReactModule = require(Parent.SignalsReact)
local FFlagFriendsCallingBugBashReportInChatModule = require(FriendsCalling.Flags.FFlagFriendsCallingBugBashReportInChat)
local GetBugBashReportStoreModule = if FFlagFriendsCallingBugBashReportInChatModule then require(FriendsCalling.Stores.GetBugBashReportStore) else nil
local GetRecentCallsStoreModule = require(FriendsCalling.Stores.GetRecentCallsStore)
local LoggerModule = require(FriendsCalling.Logger)
local GetBugBashParticipantsModule = require(FriendsCalling.Utils.getBugBashParticipants)
local GetLocalUserIdModule = require(FriendsCalling.Utils.getLocalUserId)
local SubmitBugBashReportModule = require(FriendsCalling.Utils.submitBugBashReport)
local _ = require(script.Parent.BugBashReportView)
local UseSignalStateFunction = SignalsReactModule.useSignalState
local Config = { caller = "Caller", callee = "Callee" }

return function(p1)
	-- upvalues: UseSignalStateFunction (copy), GetRecentCallsStoreModule (copy), ReactModule (copy), FFlagFriendsCallingBugBashReportInChatModule (copy), GetBugBashReportStoreModule (copy), GetLocalUserIdModule (copy), GetBugBashParticipantsModule (copy), Config (copy), Players (copy), SubmitBugBashReportModule (copy), LoggerModule (copy)
	local UseSignalStateResult = UseSignalStateFunction(GetRecentCallsStoreModule(false).getRecentCalls)
	local UseStateResult, UseStateResult2 = ReactModule.useState(false)
	local BugBashReportStoreModule = if FFlagFriendsCallingBugBashReportInChatModule and GetBugBashReportStoreModule then GetBugBashReportStoreModule(false) else nil
	local UseSignalStateResult1 = if FFlagFriendsCallingBugBashReportInChatModule and BugBashReportStoreModule then UseSignalStateFunction(BugBashReportStoreModule.getIsOpen) else false
	local UseSignalStateResult2 = if FFlagFriendsCallingBugBashReportInChatModule then UseSignalStateResult1 else UseStateResult
	local UseStateResult1, UseStateResult2_1 = ReactModule.useState("")
	local UseStateResult3, UseStateResult2_2 = ReactModule.useState({})
	local UseStateResult4, UseStateResult2_3 = ReactModule.useState(nil)
	local UseStateResult5, UseStateResult2_4 = ReactModule.useState(nil)
	local LocalUserIdModule = GetLocalUserIdModule()
	local RecentCalls = {}
	
	for _, Value in UseSignalStateResult do
		if Value.localUserId == LocalUserIdModule then
			table.insert(RecentCalls, Value)
		end
	end
	local BugBashParticipantsModule = GetBugBashParticipantsModule(RecentCalls, LocalUserIdModule)
	local Participants = {}
	
	for _, Value in BugBashParticipantsModule do
		local UserId = Value.userId
		local Setting = Config[Value.role]
		
		if Value.status ~= "" then
			Setting = `{Setting} · {Value.status}`
		end
		table.insert(Participants, {
			userId = UserId,
			label = Value.name,
			hint = `{Setting} · {Value.callId}`,
			isChecked = UseStateResult3[UserId] == true,
			onToggled = function()
				-- upvalues: UseStateResult2_2 (copy), UserId (copy)
				UseStateResult2_2(function(Tbl)
					-- upvalues: UserId (upval)
					local Copy = table.clone(Tbl)
					
					if Tbl[UserId] then
						Copy[UserId] = nil
						
						return Copy
					else
						Copy[UserId] = true
						
						return Copy
					end
				end)
			end
		})
	end
	return {
		displayOrder = p1.displayOrder,
		isAutoFocusRoot = p1.isInExperience,
		isOpen = UseSignalStateResult2,
		onOpen = ReactModule.useCallback(function()
			-- upvalues: UseStateResult2_3 (copy), UseStateResult2_4 (copy), UseStateResult2 (copy)
			UseStateResult2_3(nil)
			UseStateResult2_4(nil)
			UseStateResult2(true)
		end, {}),
		onClose = ReactModule.useCallback(function()
			-- upvalues: FFlagFriendsCallingBugBashReportInChatModule (upval), BugBashReportStoreModule (copy), UseStateResult2_3 (copy), UseStateResult2_4 (copy), UseStateResult2 (copy)
			if FFlagFriendsCallingBugBashReportInChatModule and BugBashReportStoreModule then
				UseStateResult2_3(nil)
				UseStateResult2_4(nil)
				BugBashReportStoreModule.close()
			else
				UseStateResult2(false)
			end
		end, { BugBashReportStoreModule }),
		description = UseStateResult1,
		onDescriptionChanged = UseStateResult2_1,
		recentCallCount = #RecentCalls,
		participants = Participants,
		onSubmit = function()
			-- upvalues: BugBashParticipantsModule (copy), UseStateResult3 (copy), Players (upval), p1 (copy), SubmitBugBashReportModule (upval), UseStateResult1 (copy), LocalUserIdModule (copy), RecentCalls (copy), LoggerModule (upval), UseStateResult2_3 (copy), UseStateResult2_4 (copy), UseStateResult2_1 (copy), UseStateResult2_2 (copy)
			local ReportedUserIds = {}
			
			for _, Value in BugBashParticipantsModule do
				if UseStateResult3[Value.userId] then
					table.insert(ReportedUserIds, Value.userId)
				end
			end
			local LocalPlayer = Players.LocalPlayer
			local Success, Result = pcall(SubmitBugBashReportModule, p1.logReporterService or game:GetService("LogReporterService"), {
				description = UseStateResult1,
				userId = LocalUserIdModule,
				username = if LocalPlayer then LocalPlayer.Name else nil,
				isInExperience = p1.isInExperience,
				recentCalls = RecentCalls,
				reportedUserIds = ReportedUserIds
			})
			
			if Success then
				LoggerModule:info("{} - submitted bug bash report {}: {}", script.Name, Result.reportId, Result.logUrl)
				UseStateResult2_3(Result.reportId)
				UseStateResult2_4(nil)
				UseStateResult2_1("")
				UseStateResult2_2({})
			else
				LoggerModule:warning("{} - bug bash report failed: {}", script.Name, (tostring(Result)))
				UseStateResult2_4("Couldn't send the report. Try again.")
			end
		end,
		submittedReportId = UseStateResult4,
		errorText = UseStateResult5
	}
end