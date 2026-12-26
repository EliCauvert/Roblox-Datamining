-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 4.2ms ]]

local GuiService = game:GetService("GuiService")
local CorePackages = game:GetService("CorePackages")
local RobloxGui = game:GetService("CoreGui").RobloxGui
local NotificationService = game:GetService("NotificationService")
local HttpService = game:GetService("HttpService")
local ScreenTimeModule = require(CorePackages.Workspace.Packages.ScreenTime)
local HttpRequests = ScreenTimeModule.HttpRequests
local Constants = ScreenTimeModule.Constants
local GetFFlagScreenTimeSignalRFunction = ScreenTimeModule.GetFFlagScreenTimeSignalR
local Logging = require(CorePackages.Workspace.Packages.AppCommonLib).Logging
local ErrorPromptModule = require(RobloxGui.Modules.ErrorPrompt)

local function leaveGame() --[[ Line: 16 | Recovered 3 calls inlined by the compiler ]]
	-- upvalues: GuiService (copy)
	GuiService.SelectedCoreObject = nil
	game:Shutdown()
end

local NewResult = HttpRequests:new(HttpService)
local Connection = nil

local function disconnectAndLeaveGame() --[[ Line: 32 | Recovered 2 calls inlined by the compiler ]]
	-- upvalues: Connection (ref), GuiService (copy), leaveGame (copy)
	if Connection then
		Connection:Disconnect()
		Connection = nil
	end
	leaveGame()
end

local Data = {
	displaying = nil,
	displayMessageCallback = nil,
	pendingResolveMessage = {},
	resolvedMessage = {},
	update = function(p1, List)
		for _, Value in pairs(List) do
			table.insert(p1.pendingResolveMessage, {
				id = Value.serialId,
				instructionName = Value.instructionName,
				message = Value.message,
				type = Value.type
			})
		end
		p1:processNext()
	end,
	processNext = function(p2)
		if p2.displaying then return end
		local Removed = table.remove(p2.pendingResolveMessage, 1)
		
		if not Removed then return end
		if p2.resolvedMessage[Removed.id] then
			p2:processNext()
			
			return
		end
		p2.displaying = Removed
		
		if p2.displayMessageCallback then
			p2.displayMessageCallback(Removed.message)
		end
	end,
	resolve = function(p2)
		-- upvalues: NewResult (copy)
		p2.resolvedMessage[p2.displaying.id] = p2.displaying.message
		NewResult:reportExecution(p2.displaying.instructionName, p2.displaying.id)
		p2.displaying = nil
		p2:processNext()
	end
}
local Default = ErrorPromptModule.new("Default", {
	MessageTextScaled = true,
	HideErrorCode = true,
	MenuIsOpenKey = "ScreenTimePrompt"
})
Default:setParent(RobloxGui)
local List = {
	{
		Text = "OK",
		LocalizationKey = "InGame.CommonUI.Button.Ok",
		LayoutOrder = 1,
		Primary = true,
		Callback = function()
			-- upvalues: Default (copy), Data (copy)
			Default:_close()
			Data:resolve()
		end
	}
}

function Data.displayMessageCallback(Message)
	-- upvalues: Default (copy)
	Default:_open(Message)
end

Default:updateButtons(List)
Default:setErrorTitle("Warning", "InGame.CommonUI.Title.Warning")
local X = RobloxGui.AbsoluteSize.X
local Y = RobloxGui.AbsoluteSize.Y
RobloxGui:GetPropertyChangedSignal("AbsoluteSize"):connect(function()
	-- upvalues: Default (copy), RobloxGui (copy), X (ref), Y (ref)
	if not Default then return end
	local X1 = RobloxGui.AbsoluteSize.X
	local Y1 = RobloxGui.AbsoluteSize.Y
	
	if X ~= X1 or Y ~= Y1 then
		X = X1
		Y = Y1
		Default:resizeWidthAndHeight(X, Y)
	end
end)

if Default then
	local X1 = RobloxGui.AbsoluteSize.X
	local Y1 = RobloxGui.AbsoluteSize.Y
	
	if X ~= X1 or Y ~= Y1 then
		X = X1
		Y = Y1
		Default:resizeWidthAndHeight(X, Y)
	end
end
local function screenTimeStatesUpdated(List)
	-- upvalues: Connection (ref), GuiService (copy), Data (copy), leaveGame (copy), disconnectAndLeaveGame (copy)
	local List1 = {}
	
	for _, Value in ipairs(List) do
		if Value.type == 1 then
			table.insert(List1, Value)
		elseif Value.type == 2 then
			disconnectAndLeaveGame()
			return
		else
			local _ = Value.type
		end
	end
	Data:update(List1)
end

local function requestInstructions()
	-- upvalues: NewResult (copy), screenTimeStatesUpdated (copy), Logging (copy)
	NewResult:getInstructions(function(p2, p3, p4)
		-- upvalues: screenTimeStatesUpdated (upval), Logging (upval)
		if p2 then
			screenTimeStatesUpdated(p4)
			
			return
		end
		if p3 then
			Logging.warn("ScreenTimeInGame requestInstructions failed: unauthorized")
		else
			Logging.warn("ScreenTimeInGame requestInstructions failed: error")
		end
	end)
end

Connection = NotificationService.RobloxEventReceived:Connect(function(EventData)
	-- upvalues: GetFFlagScreenTimeSignalRFunction (copy), Constants (copy), NewResult (copy), screenTimeStatesUpdated (copy), Logging (copy), Connection (ref), GuiService (copy), HttpService (copy), leaveGame (copy), disconnectAndLeaveGame (copy)
	if not GetFFlagScreenTimeSignalRFunction() then
		if EventData.namespace == Constants.HEARTBEAT_NOTIFICATIONS_NAMESPACE then
			if EventData.detailType == Constants.HEARTBEAT_CONSECUTIVE_FAILURE then
				disconnectAndLeaveGame()
			else
				local Success, Result = pcall(function()
					-- upvalues: HttpService (upval), EventData (copy)
					return HttpService:JSONDecode(EventData.detail)
				end)
				
				if not Success then
					Logging.warn("ScreenTimeInGame json decoding failed")
					
					return
				end
				if Result.notifications == nil then
					Logging.warn("ScreenTimeInGame empty heartbeat notifications")
					
					return
				end
				for _, Notification in ipairs(Result.notifications) do
					if Notification.type == Constants.HEARTBEAT_NOTIFICATION_TYPE_NEW_INSTRUCTION then
						NewResult:getInstructions(function(p2, p3, p4)
							-- upvalues: screenTimeStatesUpdated (upval), Logging (upval)
							if p2 then
								screenTimeStatesUpdated(p4)
								
								return
							end
							if p3 then
								Logging.warn("ScreenTimeInGame requestInstructions failed: unauthorized")
							else
								Logging.warn("ScreenTimeInGame requestInstructions failed: error")
							end
						end)
					end
				end
			end
		end
	elseif EventData.namespace == Constants.SIGNALR_NAMESPACE and EventData.detailType == Constants.SIGNALR_TYPE_NEW_INSTRUCTION then
		NewResult:getInstructions(function(p2, p3, p4)
			-- upvalues: screenTimeStatesUpdated (upval), Logging (upval)
			if p2 then
				screenTimeStatesUpdated(p4)
				
				return
			end
			if p3 then
				Logging.warn("ScreenTimeInGame requestInstructions failed: unauthorized")
			else
				Logging.warn("ScreenTimeInGame requestInstructions failed: error")
			end
		end)
	end
end)