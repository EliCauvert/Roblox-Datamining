-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 4.6ms ]]

local CoreGui = game:GetService("CoreGui")
local RobloxGui = CoreGui.RobloxGui
local Shell = RobloxGui:FindFirstChild("Modules"):FindFirstChild("Shell")
local AnalyticsModule = require(script.Parent.Analytics)
local AppStateModule = require(script.Parent.AppState)
local GlobalSettingsModule = require(script.Parent.GlobalSettings)
local ScreenItemModule = require(script.Parent.Models.ScreenItem)
local PageHeartbeatTimerModule = require(script.Parent.PageHeartbeatTimer)
local InsertScreenModule = require(script.Parent.Actions.InsertScreen)
local RemoveScreenModule = require(script.Parent.Actions.RemoveScreen)
local ContentHistoryModule = require(Shell.XboxPrimaryNav:FindFirstChild("contentHistory"))
local GetFIntXboxPrimaryNavABLoggingModule = require(Shell.Flags.GetFIntXboxPrimaryNavABLogging)
local CreateFunction = require(game:GetService("CorePackages").Workspace.Packages.AppCommonLib).Create
local T = {}
local Map = { [1] = RobloxGui }

local function getScreenPriority(Screen) --[[ Line: 25 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: GlobalSettingsModule (copy)
	return if Screen.GetPriority == nil then GlobalSettingsModule.DefaultPriority else Screen:GetPriority()
end

local function setRBXEventStream_Screen(Screen, Status)
	-- upvalues: AnalyticsModule (copy)
	if Screen and type(Screen.GetAnalyticsInfo) == "function" then
		local AnalyticsInfo = Screen:GetAnalyticsInfo()
		
		if type(AnalyticsInfo) == "table" and AnalyticsInfo[AnalyticsModule.WidgetNames("WidgetId")] then
			AnalyticsInfo.Status = Status
			AnalyticsModule.SetRBXEventStream("Widget", AnalyticsInfo)
		end
	end
end

local Module = {
	GetScreenGuiByPriority = function(_, A: number)
		-- upvalues: Map (copy), CreateFunction (copy), CoreGui (copy)
		local Largest = math.max(1, A)
		
		if not Map[Largest] then
			for i = 1, Largest do
				if not Map[i] then
					Map[i] = CreateFunction("ScreenGui")({ Name = "AppShell" .. tostring(i), Parent = CoreGui })
				end
			end
		end
		return Map[Largest]
	end
}

function Module:OpenScreen(Screen, HidePrevious: boolean)
	-- upvalues: T (copy), ScreenItemModule (copy), GlobalSettingsModule (copy), GetFIntXboxPrimaryNavABLoggingModule (copy), Module (copy), ContentHistoryModule (copy), AppStateModule (copy), InsertScreenModule (copy), getScreenPriority (copy)
	if HidePrevious == nil then
		HidePrevious = true
	end
	local Data = { hidePrevious = HidePrevious }
	local Text = tostring(Screen)
	T[Text] = { isShown = false, screen = Screen }
	local NewScreenItem = ScreenItemModule.new(Text, getScreenPriority(Screen), Data)
	
	if GetFIntXboxPrimaryNavABLoggingModule() > 0 then
		local TopScreen = Module:GetTopScreen()
		
		if TopScreen then
			ContentHistoryModule:setLastSelectedContent(TopScreen)
		end
	end
	AppStateModule.store:dispatch(InsertScreenModule(NewScreenItem))
end

function Module:CloseCurrent(p1)
	-- upvalues: AppStateModule (copy), T (copy), RemoveScreenModule (copy)
	local ScreenList = AppStateModule.store:getState().ScreenList
	local Screen = #ScreenList > 0 and ScreenList[1]
	
	if not Screen or not T[Screen.id] then return end
	if not p1 or Screen.id == tostring(p1) then
		AppStateModule.store:dispatch(RemoveScreenModule(Screen))
	end
end

local function handleScreensRemoved(List)
	-- upvalues: T (copy), setRBXEventStream_Screen (copy)
	local T1 = {}
	
	for _, Value in ipairs(List) do
		T1[Value.id] = true
	end
	local List1 = {}
	
	for i, _ in pairs(T) do
		if not T1[i] then
			table.insert(List1, i)
		end
	end
	for _, Value1 in ipairs(List1) do
		local Entry = T[Value1]
		
		if Entry then
			local Screen = Entry.screen
			Screen:RemoveFocus()
			Screen:Hide()
			
			if Screen.ScreenRemoved then
				Screen:ScreenRemoved()
			end
			setRBXEventStream_Screen(Screen, "Close")
		end
		T[Value1] = nil
	end
end

local function handleScreensAdded(p1)
	-- upvalues: T (copy), setRBXEventStream_Screen (copy), PageHeartbeatTimerModule (copy), AnalyticsModule (copy)
	for i = #p1, 1, -1 do
		local Entry = T[p1[i].id]
		
		if Entry then
			local Screen = Entry.screen
			
			if i > 1 then
				local HidePrevious = true
				local v1 = p1[i - 1]
				
				if v1 and v1.data then
					HidePrevious = v1.data.hidePrevious
				end
				Screen:RemoveFocus()
				
				if HidePrevious then
					Screen:Hide()
					Entry.isShown = false
				end
				if not Entry.isShown and not HidePrevious then
					Screen:Show()
					Entry.isShown = true
				end
			else
				if not Entry.isShown then
					Screen:Show()
					Entry.isShown = true
					setRBXEventStream_Screen(Screen, "Show")
				end
				Screen:Focus()
				setRBXEventStream_Screen(Screen, "Focus")
				local AnalyticsInfo = Entry.screen.GetAnalyticsInfo and Entry.screen.GetAnalyticsInfo()
				
				if AnalyticsInfo then
					PageHeartbeatTimerModule.onPageChanged(AnalyticsInfo[AnalyticsModule.WidgetNames("WidgetId")])
				end
			end
		end
	end
	AnalyticsModule.reportPageChanged()
end

local function update(ScreenList) --[[ Line: 181 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: handleScreensRemoved (copy), handleScreensAdded (copy)
	handleScreensRemoved(ScreenList)
	handleScreensAdded(ScreenList)
end

AppStateModule.store.changed:connect(function(Value, p2)
	-- upvalues: handleScreensRemoved (copy), handleScreensAdded (copy), update (copy)
	local ScreenList = Value.ScreenList
	
	if ScreenList ~= p2.ScreenList then
		update(ScreenList)
	end
end)

function Module:GetTopScreen()
	-- upvalues: AppStateModule (copy), T (copy)
	local ScreenList = AppStateModule.store:getState().ScreenList
	
	return if ScreenList and #ScreenList > 0 then T[ScreenList[1].id].screen else nil
end

return Module