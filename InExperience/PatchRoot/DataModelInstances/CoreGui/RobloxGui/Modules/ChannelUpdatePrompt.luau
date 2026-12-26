-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.3ms ]]

local RobloxGui = game:GetService("CoreGui").RobloxGui
local NotificationService = game:GetService("NotificationService")
local HttpService = game:GetService("HttpService")
local AppUpdateService = game:GetService("AppUpdateService")
local ErrorPromptModule = require(RobloxGui.Modules.ErrorPrompt)
local RobloxTranslatorModule = require(game:GetService("CorePackages").Workspace.Packages.RobloxTranslator)

local function translateOrFallback(p1, p2, p3)
	-- upvalues: RobloxTranslatorModule (copy)
	local Success, Result = pcall(function()
		-- upvalues: RobloxTranslatorModule (upval), p1 (copy), p3 (copy)
		return RobloxTranslatorModule:FormatByKey(p1, p3)
	end)
	
	return Success and Result or p2
end

local function performUpdate()
	-- upvalues: AppUpdateService (copy)
	AppUpdateService:PerformManagedUpdate()
end

local function resolveUpdateName(UpdateType, p1) --[[ Line: 32 | Recovered 1 call inlined by the compiler ]]
	return if UpdateType == "BetaProgram" then p1.betaProgramName elseif UpdateType == "BoundChannel" then p1.channelName else nil
end

return {
	init = function()
		-- upvalues: ErrorPromptModule (copy), RobloxGui (copy), RobloxTranslatorModule (copy), performUpdate (copy), NotificationService (copy), HttpService (copy), AppUpdateService (copy), resolveUpdateName (copy)
		local Default = ErrorPromptModule.new("Default", {
			MessageTextScaled = true,
			HideErrorCode = true,
			MenuIsOpenKey = "ChannelUpdatePrompt"
		})
		Default:setParent(RobloxGui)
		
		local function showUpdatePrompt(UpdateType, p1)
			-- upvalues: RobloxTranslatorModule (upval), Default (copy)
			local p2 = p1 or ""
			local v1 = nil
			
			if UpdateType == "BetaProgram" then
				local Text = "An update is required for the Beta Program you are in: \"" .. p2 .. "\"."
				local Data = { RBX_NAME = p2 }
				local Str = "InGame.ChannelUpdatePrompt.Message.BetaProgram"
				local Success, Result = pcall(function()
					-- upvalues: RobloxTranslatorModule (upval), Str (copy), Data (copy)
					return RobloxTranslatorModule:FormatByKey(Str, Data)
				end)
				v1 = Success and Result or Text
			else
				if UpdateType ~= "BoundChannel" then
					warn("ChannelUpdatePrompt: unknown updateType '" .. tostring(UpdateType) .. "', skipping prompt")
					
					return
				end
				local Text = "An update is required for the channel you are bound to: \"" .. p2 .. "\"."
				local Data1 = { RBX_NAME = p2 }
				local Str1 = "InGame.ChannelUpdatePrompt.Message.BoundChannel"
				local Success1, Result1 = pcall(function()
					-- upvalues: RobloxTranslatorModule (upval), Str1 (copy), Data1 (copy)
					return RobloxTranslatorModule:FormatByKey(Str1, Data1)
				end)
				v1 = Success1 and Result1 or Text
			end
			Default:_open(v1)
		end
		
		Default:updateButtons({
			{
				Text = "Restart Now",
				LocalizationKey = "InGame.CommonUI.Button.RestartNow",
				LayoutOrder = 1,
				Primary = true,
				Callback = performUpdate
			}
		})
		Default:setErrorTitle("Update Required", "InGame.CommonUI.Title.UpdateRequired")
		local X = RobloxGui.AbsoluteSize.X
		local Y = RobloxGui.AbsoluteSize.Y
		RobloxGui:GetPropertyChangedSignal("AbsoluteSize"):Connect(function()
			-- upvalues: RobloxGui (upval), X (ref), Y (ref), Default (copy)
			local X1 = RobloxGui.AbsoluteSize.X
			local Y1 = RobloxGui.AbsoluteSize.Y
			
			if X ~= X1 or Y ~= Y1 then
				X = X1
				Y = Y1
				Default:resizeWidthAndHeight(X, Y)
			end
		end)
		local X1 = RobloxGui.AbsoluteSize.X
		local Y1 = RobloxGui.AbsoluteSize.Y
		
		if X ~= X1 or Y ~= Y1 then
			X = X1
			Y = Y1
			Default:resizeWidthAndHeight(X, Y)
		end
		NotificationService.RobloxEventReceived:Connect(function(EventData)
			-- upvalues: HttpService (upval), showUpdatePrompt (copy), resolveUpdateName (upval)
			if EventData.namespace == "ChannelUpdateRequired" then
				local Data = HttpService:JSONDecode(EventData.detail)
				local UpdateType = Data.updateType
				showUpdatePrompt(Data.updateType, resolveUpdateName(UpdateType, Data))
			end
		end)
		local Success, Result = pcall(function()
			-- upvalues: AppUpdateService (upval)
			return AppUpdateService:GetProtocolLaunchUpdateType()
		end)
		local Success1, Result1 = pcall(function()
			-- upvalues: AppUpdateService (upval)
			return AppUpdateService:GetProtocolLaunchUpdateName()
		end)
		
		if Success and Result ~= "" then
			showUpdatePrompt(Result, Success1 and Result1 or "")
		end
	end
}