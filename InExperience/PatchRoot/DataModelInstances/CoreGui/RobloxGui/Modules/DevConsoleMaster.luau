local CoreGui = game:GetService("CoreGui")
local StarterGui = game:GetService("StarterGui")
local UserInputService = game:GetService("UserInputService")
local CorePackages = game:GetService("CorePackages")
local Players = game:GetService("Players")
local RoactModule = require(CorePackages.Packages.Roact)
local RoduxModule = require(CorePackages.Packages.Rodux)
local RoactRoduxModule = require(CorePackages.Packages.RoactRodux)
local DevConsole = script.Parent.DevConsole
local ConstantsModule = require(DevConsole.Constants)
local Components = DevConsole.Components
local DevConsoleWindowModule = require(Components.DevConsoleWindow)
local DataProviderModule = require(Components.DataProvider)
local MainViewLogModule = require(Components.Log.MainViewLog)
local MainViewMemoryModule = require(Components.Memory.MainViewMemory)
local MainViewNetworkModule = require(Components.Network.MainViewNetwork)
local MainViewScriptsModule = require(Components.Scripts.MainViewScripts)
local MainViewDataStoresModule = require(Components.DataStores.MainViewDataStores)
local MainViewServerStatsModule = require(Components.ServerStats.MainViewServerStats)
local MainViewActionBindingsModule = require(Components.ActionBindings.MainViewActionBindings)
local MainViewServerJobsModule = require(Components.ServerJobs.MainViewServerJobs)
local MainViewMicroProfilerModule = require(Components.MicroProfiler.MainViewMicroProfiler)
local MainViewScriptProfilerModule = require(Components.ScriptProfiler.MainViewScriptProfiler)
local MainViewDebugVisualizationsModule = require(Components.DebugVisualizations.MainViewDebugVisualizations)
local MainViewLuauHeapModule = require(Components.LuauHeap.MainViewLuauHeap)
local MainViewVoiceChatModule = require(Components.VoiceChat.MainViewVoiceChat)
local MainViewVoiceDebugModule = require(Components.VoiceDebug.MainViewVoiceDebug)
local GetFFlagVoiceDebugConsoleV2Module = require(Components.VoiceDebug.GetFFlagVoiceDebugConsoleV2)
local IsVoiceDebugTabEngineVersionSupportedModule = require(Components.VoiceDebug.IsVoiceDebugTabEngineVersionSupported)
local GetFFlagDevConsoleVoiceDebugPlayerVisibleModule = require(Components.GetFFlagDevConsoleVoiceDebugPlayerVisible)
local VoiceDebugRoleTabModule = require(Components.VoiceDebug.VoiceDebugRoleTab)
local VoiceDebugRoleConstantsModule = require(Components.VoiceDebug.VoiceDebugRoleConstants)
local MainViewRequestOrchestratorModule = require(Components.RequestOrchestrator.MainViewRequestOrchestrator)
local RCCProfilerDataCompleteListenerModule = require(Components.MicroProfiler.RCCProfilerDataCompleteListener)
local GetClientReplicatorModule = require(DevConsole.Util.getClientReplicator)
local MainViewModule = require(DevConsole.Reducers.MainView)
local DevConsoleReducerModule = require(DevConsole.Reducers.DevConsoleReducer)
local Actions = DevConsole.Actions
local SetDevConsoleVisibilityModule = require(Actions.SetDevConsoleVisibility)
local SetTabListModule = require(Actions.SetTabList)
local DevConsoleAnalyticsModule = require(DevConsole.MiddleWare.DevConsoleAnalytics)
local PlayerPermissionsModule = require(CoreGui.RobloxGui.Modules.PlayerPermissionsModule)
local ScriptProfilerEngineFeature = game:GetEngineFeature("ScriptProfiler")
local DevConsoleRequestOrchestratorTab2 = game:DefineFastFlag("DevConsoleRequestOrchestratorTab2", false)
local DevConsoleAdminSeesDevTabs = game:DefineFastFlag("DevConsoleAdminSeesDevTabs", false)
local InputDebugDevConsoleEngineFeature = game:GetEngineFeature("InputDebugDevConsole")
local v1: number = if InputDebugDevConsoleEngineFeature then 1 else 0
local MainViewInputDebugModule = if InputDebugDevConsoleEngineFeature then require(Components.InputDebug.MainViewInputDebug) else nil
local FFlagDevConsoleLoadOnFirstUseModule = require(CoreGui.RobloxGui.Modules.Flags.FFlagDevConsoleLoadOnFirstUse)
local Default = require(CoreGui.RobloxGui.Modules.VoiceChat.VoiceChatServiceManager).default
local v2 = false
local Tbl = {
	Log = {
		layoutOrder = 1,
		hasClientServer = true,
		tab = MainViewLogModule
	},
	Memory = {
		layoutOrder = 2,
		hasClientServer = true,
		tab = MainViewMemoryModule
	},
	Network = {
		layoutOrder = 3,
		hasClientServer = true,
		tab = MainViewNetworkModule
	},
	Scripts = { layoutOrder = 4, tab = MainViewScriptsModule },
	DataStores = { layoutOrder = 5, tab = MainViewDataStoresModule },
	ServerStats = { layoutOrder = 6, tab = MainViewServerStatsModule },
	ActionBindings = { layoutOrder = 7, tab = MainViewActionBindingsModule },
	ServerJobs = { layoutOrder = 8, tab = MainViewServerJobsModule },
	MicroProfiler = { layoutOrder = 9, tab = MainViewMicroProfilerModule },
	DebugVisualizations = {
		layoutOrder = 10,
		tab = MainViewDebugVisualizationsModule
	},
	ScriptProfiler = if ScriptProfilerEngineFeature then { layoutOrder = 11, tab = MainViewScriptProfilerModule } else nil,
	LuauHeap = { layoutOrder = 12, tab = MainViewLuauHeapModule },
	["Input Debug"] = if InputDebugDevConsoleEngineFeature then { layoutOrder = 13, tab = MainViewInputDebugModule } else nil
}
local config = {
	Log = { layoutOrder = 1, tab = MainViewLogModule },
	Memory = { layoutOrder = 2, tab = MainViewMemoryModule },
	ScriptProfiler = if ScriptProfilerEngineFeature then { layoutOrder = 3, tab = MainViewScriptProfilerModule } else nil,
	LuauHeap = { layoutOrder = 4, tab = MainViewLuauHeapModule },
	VoiceChat = if GetFFlagVoiceDebugConsoleV2Module() or not game:GetEngineFeature(ConstantsModule.EngineFeature.VoiceChatDevConsoleTab) or not Default or not Default:canUseService() then nil else { layoutOrder = 5, tab = MainViewVoiceChatModule }
}
local TabList = {
	Log = { layoutOrder = 1, tab = MainViewLogModule },
	Memory = { layoutOrder = 2, tab = MainViewMemoryModule }
}
local config1 = {
	VoiceChat = {
		tab = MainViewVoiceChatModule,
		layoutOrder = v1 + 13,
		isEnabled = function()
			-- upvalues: GetFFlagVoiceDebugConsoleV2Module (copy), ConstantsModule (copy), Default (copy)
			return not GetFFlagVoiceDebugConsoleV2Module() and (game:GetEngineFeature(ConstantsModule.EngineFeature.VoiceChatDevConsoleTab) and (Default ~= nil and Default:canUseService()))
		end
	},
	VoiceDebug = {
		tab = MainViewVoiceDebugModule,
		layoutOrder = v1 + 14,
		playerVisibleLayoutOrder = v1 + 13,
		isEnabled = function()
			-- upvalues: v2 (ref)
			return v2
		end
	},
	RequestOrchestrator = {
		layoutOrder = 100,
		tab = MainViewRequestOrchestratorModule,
		isEnabled = function()
			-- upvalues: DevConsoleRequestOrchestratorTab2 (copy)
			return DevConsoleRequestOrchestratorTab2
		end
	}
}
local Module = {}
Module.__index = Module
local config2 = {
	[Enum.Platform.Windows] = ConstantsModule.FormFactor.Large,
	[Enum.Platform.OSX] = ConstantsModule.FormFactor.Large,
	[Enum.Platform.IOS] = ConstantsModule.FormFactor.Small,
	[Enum.Platform.Android] = ConstantsModule.FormFactor.Small,
	[Enum.Platform.XBoxOne] = ConstantsModule.FormFactor.Console,
	[Enum.Platform.PS4] = ConstantsModule.FormFactor.Console,
	[Enum.Platform.PS3] = ConstantsModule.FormFactor.Console,
	[Enum.Platform.XBox360] = ConstantsModule.FormFactor.Console,
	[Enum.Platform.WiiU] = ConstantsModule.FormFactor.Console,
	[Enum.Platform.NX] = ConstantsModule.FormFactor.Console,
	[Enum.Platform.Ouya] = ConstantsModule.FormFactor.Console,
	[Enum.Platform.AndroidTV] = ConstantsModule.FormFactor.Console,
	[Enum.Platform.Chromecast] = ConstantsModule.FormFactor.Console,
	[Enum.Platform.Linux] = ConstantsModule.FormFactor.Large,
	[Enum.Platform.SteamOS] = ConstantsModule.FormFactor.Console,
	[Enum.Platform.WebOS] = ConstantsModule.FormFactor.Large,
	[Enum.Platform.DOS] = ConstantsModule.FormFactor.Large,
	[Enum.Platform.BeOS] = ConstantsModule.FormFactor.Large,
	[Enum.Platform.UWP] = ConstantsModule.FormFactor.Large,
	[Enum.Platform.None] = ConstantsModule.FormFactor.Large
}

local function _()
	-- upvalues: PlayerPermissionsModule (copy), Players (copy)
	return PlayerPermissionsModule.IsPlayerAdminAsync(Players.LocalPlayer)
end

local function getAdminTabList()
	-- upvalues: Tbl (copy), config1 (copy), GetFFlagDevConsoleVoiceDebugPlayerVisibleModule (copy)
	local Copy = table.clone(Tbl)
	
	for i, VoiceDebug in pairs(config1) do
		if VoiceDebug.isEnabled == nil or VoiceDebug.isEnabled() then
			if GetFFlagDevConsoleVoiceDebugPlayerVisibleModule() then
				Copy[i] = {
					tab = VoiceDebug.tab,
					layoutOrder = VoiceDebug.playerVisibleLayoutOrder or VoiceDebug.layoutOrder
				}
			else
				Copy[i] = {
					tab = VoiceDebug.tab,
					layoutOrder = VoiceDebug.layoutOrder
				}
			end
		end
	end
	return Copy
end

function Module.new()
	-- upvalues: Module (copy)
	local t = {}
	setmetatable(t, Module)
	t.init = false
	t.isDeveloperTabListActive = false
	t.isEmployee = false
	t.waitForStart = true
	t.waitForStartBindable = Instance.new("BindableEvent")
	coroutine.wrap(function()
		-- upvalues: t (copy)
		t:SetupDevConsole()
	end)()
	
	return t
end

function Module:SetupDevConsole()
	-- upvalues: UserInputService (copy), config2 (copy), MainViewModule (copy), SetTabListModule (copy), TabList (copy), DevConsoleAnalyticsModule (copy), RoduxModule (copy), DevConsoleReducerModule (copy), RoactModule (copy), RoactRoduxModule (copy), DataProviderModule (copy), DevConsoleWindowModule (copy), ConstantsModule (copy), RCCProfilerDataCompleteListenerModule (copy)
	local Entry = config2[UserInputService:GetPlatform()]
	self.store = RoduxModule.Store.new(DevConsoleReducerModule, {
		MainView = MainViewModule(nil, SetTabListModule(TabList, "Log"))
	}, { DevConsoleAnalyticsModule })
	self.root = RoactModule.createElement(RoactRoduxModule.StoreProvider, { store = self.store }, {
		DataProvider = RoactModule.createElement(DataProviderModule, { isDeveloperView = false }, {
			App = RoactModule.createElement("ScreenGui", { OnTopOfCoreBlur = true, DisplayOrder = 10 }, {
				DevConsoleWindow = RoactModule.createElement(DevConsoleWindowModule, {
					isDeveloperView = false,
					isMinimized = false,
					formFactor = Entry,
					isVisible = self.store:getState().DisplayOptions.isVisible,
					position = ConstantsModule.MainWindowInit.Position,
					size = ConstantsModule.MainWindowInit.Size,
					tabList = TabList,
					onCloseCallback = function(p1)
						-- upvalues: self (copy)
						self:SetServerStatsConnection(p1)
					end
				}),
				RCCProfilerDataCompleteListener = RoactModule.createElement(RCCProfilerDataCompleteListenerModule)
			})
		})
	})
	self.waitForStart = false
	self.waitForStartBindable:Fire()
end

local NewModule = Module.new()

function Module:refreshTabList()
	-- upvalues: SetTabListModule (copy), getAdminTabList (copy), GetFFlagDevConsoleVoiceDebugPlayerVisibleModule (copy), Tbl (copy)
	if self.isEmployee then
		self.store:dispatch(SetTabListModule(getAdminTabList(), "Log", true))
		
		return
	end
	if self.isDeveloperTabListActive then
		if GetFFlagDevConsoleVoiceDebugPlayerVisibleModule() then
			self.store:dispatch(SetTabListModule(table.clone(Tbl), "Log", true))
			
			return
		end
		self.store:dispatch(SetTabListModule(Tbl, "Log", true))
	end
end

function Module.refreshVoiceDevConsoleAvailability(p1)
	-- upvalues: GetFFlagVoiceDebugConsoleV2Module (copy), Default (copy), IsVoiceDebugTabEngineVersionSupportedModule (copy), v2 (ref), GetFFlagDevConsoleVoiceDebugPlayerVisibleModule (copy), Tbl (copy), VoiceDebugRoleTabModule (copy), VoiceDebugRoleConstantsModule (copy), v1 (copy)
	if not GetFFlagVoiceDebugConsoleV2Module() then return end
	if not Default then return end
	if IsVoiceDebugTabEngineVersionSupportedModule.get() then
		local function apply()
			-- upvalues: Default (upval), v2 (upval), GetFFlagDevConsoleVoiceDebugPlayerVisibleModule (upval), Tbl (upval), VoiceDebugRoleTabModule (upval), VoiceDebugRoleConstantsModule (upval), v1 (upval), p1 (copy)
			local VoiceChatAvailableResult = Default:VoiceChatAvailable()
			
			if VoiceChatAvailableResult == v2 then return end
			v2 = VoiceChatAvailableResult
			
			if GetFFlagDevConsoleVoiceDebugPlayerVisibleModule() then
				Tbl.VoiceDebug = if v2 then {
					tab = VoiceDebugRoleTabModule.Creator,
					layoutOrder = VoiceDebugRoleConstantsModule.CREATOR_TAB_LAYOUT_ORDER + v1
				} else nil
			end
			p1:refreshTabList()
			
			if GetFFlagDevConsoleVoiceDebugPlayerVisibleModule() then
				p1:refreshPlayerVoiceDebugTab()
			end
		end
		
		Default:asyncInit():andThen(apply):catch(apply)
		
		return
	end
end

function Module:refreshPlayerVoiceDebugTab()
	-- upvalues: GetFFlagDevConsoleVoiceDebugPlayerVisibleModule (copy), GetFFlagVoiceDebugConsoleV2Module (copy), Default (copy), v2 (ref), TabList (copy), VoiceDebugRoleTabModule (copy), VoiceDebugRoleConstantsModule (copy), MainViewVoiceDebugModule (copy), SetTabListModule (copy)
	if not GetFFlagDevConsoleVoiceDebugPlayerVisibleModule() then return end
	TabList.VoiceDebug = nil
	
	if GetFFlagVoiceDebugConsoleV2Module() and (Default and v2) then
		if GetFFlagDevConsoleVoiceDebugPlayerVisibleModule() then
			TabList.VoiceDebug = {
				tab = VoiceDebugRoleTabModule.Player,
				layoutOrder = VoiceDebugRoleConstantsModule.PLAYER_TAB_LAYOUT_ORDER
			}
		else
			TabList.VoiceDebug = { layoutOrder = 3, tab = MainViewVoiceDebugModule }
		end
	end
	if not self.isEmployee and not self.isDeveloperTabListActive and not self.isLegacyAdmin then
		if GetFFlagDevConsoleVoiceDebugPlayerVisibleModule() then
			self.store:dispatch(SetTabListModule(table.clone(TabList), "Log", false))
			
			return
		end
		self.store:dispatch(SetTabListModule(TabList, "Log", false))
	end
end

function Module:Start()
	-- upvalues: RoactModule (copy), CoreGui (copy), GetClientReplicatorModule (copy), DevConsoleAdminSeesDevTabs (copy), PlayerPermissionsModule (copy), Players (copy), GetFFlagDevConsoleVoiceDebugPlayerVisibleModule (copy), SetTabListModule (copy), config (copy), Tbl (copy)
	if not self.init then
		if self.waitForStart then
			self.waitForStartBindable.Event:Wait()
		end
		self.init = true
		self.element = RoactModule.mount(self.root, CoreGui, "DevConsoleMaster")
		local ClientReplicatorModule = GetClientReplicatorModule()
		task.spawn(function()
			-- upvalues: DevConsoleAdminSeesDevTabs (upval), PlayerPermissionsModule (upval), Players (upval), self (copy), GetFFlagDevConsoleVoiceDebugPlayerVisibleModule (upval), SetTabListModule (upval), config (upval)
			if not DevConsoleAdminSeesDevTabs then
				if PlayerPermissionsModule.IsPlayerAdminAsync(Players.LocalPlayer) and not self.isDeveloperTabListActive then
					if GetFFlagDevConsoleVoiceDebugPlayerVisibleModule() then
						self.isLegacyAdmin = true
					end
					self.store:dispatch(SetTabListModule(config, "Log", false))
				end
			elseif PlayerPermissionsModule.IsPlayerAdminAsync(Players.LocalPlayer) then
				self.isEmployee = true
				self:refreshTabList()
				
				return
			end
		end)
		task.spawn(function()
			-- upvalues: self (copy)
			self:refreshVoiceDevConsoleAvailability()
		end)
		
		if ClientReplicatorModule then
			self._statsConnector = ClientReplicatorModule.StatsReceived:connect(function(_)
				-- upvalues: self (copy), DevConsoleAdminSeesDevTabs (upval), SetTabListModule (upval), Tbl (upval)
				if not self._statsConnector then return end
				self._statsConnector:Disconnect()
				self._statsConnector = nil
				self.isDeveloperTabListActive = true
				
				if DevConsoleAdminSeesDevTabs then
					self:refreshTabList()
					
					return
				else
					self.store:dispatch(SetTabListModule(Tbl, "Log", true))
				end
			end)
			self:SetServerStatsConnection(true)
		end
	end
end

function Module:ToggleVisibility()
	-- upvalues: GetFFlagVoiceDebugConsoleV2Module (copy), NewModule (copy)
	if not self.init then
		if GetFFlagVoiceDebugConsoleV2Module() then
			self:Start()
		else
			NewModule:Start()
		end
	end
	self:SetVisibility(not self.store:getState().DisplayOptions.isVisible)
end

function Module:GetVisibility(): boolean
	if self.init then
		local State = self.store:getState()
		
		return if State and State.DisplayOptions then State.DisplayOptions.isVisible and not State.DisplayOptions.isMinimized else false
	else
		return false
	end
end

function Module:SetServerStatsConnection(Request)
	-- upvalues: GetClientReplicatorModule (copy)
	local ClientReplicatorModule = GetClientReplicatorModule()
	
	if ClientReplicatorModule then
		ClientReplicatorModule:RequestServerStats(Request)
	end
end

function Module:SetVisibility(NoIsVisible)
	-- upvalues: GetFFlagVoiceDebugConsoleV2Module (copy), NewModule (copy), SetDevConsoleVisibilityModule (copy)
	if type(NoIsVisible) == "boolean" then
		if self.init or not NoIsVisible then
			if GetFFlagVoiceDebugConsoleV2Module() and NoIsVisible then
				self:refreshVoiceDevConsoleAvailability()
			end
		elseif GetFFlagVoiceDebugConsoleV2Module() then
			self:Start()
		else
			NewModule:Start()
		end
		self:SetServerStatsConnection(NoIsVisible)
		self.store:dispatch(SetDevConsoleVisibilityModule(NoIsVisible))
	end
end

if not FFlagDevConsoleLoadOnFirstUseModule then
	StarterGui:RegisterGetCore("DevConsoleVisible", function()
		-- upvalues: NewModule (copy)
		return NewModule:GetVisibility()
	end)
	StarterGui:RegisterSetCore("DevConsoleVisible", function(p1: boolean)
		-- upvalues: NewModule (copy)
		if type(p1) ~= "boolean" then
			error("DevConsoleVisible must be given a boolean value.")
		end
		NewModule:SetVisibility(p1)
	end)
end
if GetFFlagVoiceDebugConsoleV2Module() then
	NewModule.Klass = Module
end
return NewModule