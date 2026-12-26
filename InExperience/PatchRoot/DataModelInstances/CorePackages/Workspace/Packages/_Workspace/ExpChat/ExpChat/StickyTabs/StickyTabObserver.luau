-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 11.7ms ]]

local ExpChat = script:FindFirstAncestor("ExpChat")
local Parent = ExpChat.Parent
local TextChatService = game:GetService("TextChatService")
local SignalsModule = require(Parent.Signals)
local ExpChatSharedModule = require(Parent.ExpChatShared)
local FriendsChatTabNameModule = require(Parent.FriendsChat.FriendsChatTabName)
local FFlagExpChatUseChannelTabsStore = require(Parent.SharedFlags).FFlagExpChatUseChannelTabsStore
local GetChannelTabsStoreModule = require(ExpChat.Stores.GetChannelTabsStore)
local PerUserAppStorageModule = require(Parent.ExpChatShared.perUserAppStorage)
local IsStickyTabRestoreEnabledModule = require(ExpChat.isStickyTabRestoreEnabled)
local _ = require(script.Parent.StickyTabsStore)
local SelectTabByTypeModule = require(ExpChat.TabNavigation.selectTabByType)
local HasUserSelectedTabModule = require(ExpChat.mountClientApp.helpers.hasUserSelectedTab)
local StickyTabCountersModule = require(script.Parent.StickyTabCounters)
local FFlagGlobalTextChatAddPlaySessionFieldModule = require(ExpChat.Flags.FFlagGlobalTextChatAddPlaySessionField)
local Copy = table.clone(ExpChatSharedModule.Analytics.DefaultStandardizedFields)
table.insert(Copy, Enum.TelemetryStandardizedField.AddPlaceInstanceId)

if FFlagGlobalTextChatAddPlaySessionFieldModule then
	table.insert(Copy, Enum.TelemetryStandardizedField.AddPlaySessionId)
end
local ExpChatStickyTabTimeLimitSeconds = game:DefineFastInt("ExpChatStickyTabTimeLimitSeconds", 10)
local Module = {}
local v1 = nil
local v2: (() -> ())? = nil
local Connection = nil
local Data = nil
local SelectedTabName = nil
local DelayedThread = nil
local Stabilized_tab = nil
local ClockTime = 0

local function isCustomChannel(FriendsChatTabNameModule1): boolean
	-- upvalues: FriendsChatTabNameModule (copy)
	return FriendsChatTabNameModule1 ~= "RBXGeneral" and (FriendsChatTabNameModule1 ~= "RBXGlobal" and FriendsChatTabNameModule1 ~= FriendsChatTabNameModule)
end

local function save(SelectedTabName) --[[ Line: 75 | Recovered 3 calls inlined by the compiler ]]
	-- upvalues: IsStickyTabRestoreEnabledModule (copy), PerUserAppStorageModule (copy)
	if IsStickyTabRestoreEnabledModule() then
		local GameId = game.GameId
		PerUserAppStorageModule.updateEntry("ExpChatStickyTab", function(p1)
			-- upvalues: SelectedTabName (copy), GameId (copy)
			return if p1.tabName == SelectedTabName and p1.experienceId == GameId then nil else { tabName = SelectedTabName, experienceId = GameId }
		end)
	end
end

local function getTabType(ChannelName): string --[[ Line: 88 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: FriendsChatTabNameModule (copy)
	return if ChannelName == "RBXGlobal" then "UniverseChat" elseif ChannelName == FriendsChatTabNameModule then "FriendsChat" else "TextChat"
end

local function getAllChannelTabs(p1) --[[ Line: 97 | Recovered 2 calls inlined by the compiler ]]
	-- upvalues: FFlagExpChatUseChannelTabsStore (copy), GetChannelTabsStoreModule (copy)
	return if FFlagExpChatUseChannelTabsStore then GetChannelTabsStoreModule(false).getChannelTabsState(false).allChannelTabs else p1:getState().ChannelTabs.allChannelTabs
end

local function getSelectedTabName(p1)
	-- upvalues: FFlagExpChatUseChannelTabsStore (copy), GetChannelTabsStoreModule (copy)
	if FFlagExpChatUseChannelTabsStore then
		return GetChannelTabsStoreModule(false).getSelectedTabName(false)
	else
		return p1:getState().ChannelTabs.selectedTabName
	end
end

local function readStickyTab()
	-- upvalues: PerUserAppStorageModule (copy), FriendsChatTabNameModule (copy)
	local ExpChatStickyTabEntry = PerUserAppStorageModule.getEntry("ExpChatStickyTab")
	
	if type(ExpChatStickyTabEntry) ~= "table" then
		return nil
	end
	local TabName = ExpChatStickyTabEntry.tabName
	
	if type(TabName) == "string" then
		local IsNotExperienceIdMatch: boolean = TabName ~= "RBXGeneral" and (TabName ~= "RBXGlobal" and TabName ~= FriendsChatTabNameModule and ExpChatStickyTabEntry.experienceId ~= game.GameId)
		
		return {
			tabName = TabName,
			status = if IsNotExperienceIdMatch then "other_experience" else "pending"
		}
	else
		return nil
	end
end

local function isStickyTabPending(SelectedTabName): boolean --[[ Line: 125 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: Data (ref)
	return Data ~= nil and (Data.status == "pending" and (SelectedTabName == nil or Data.tabName == SelectedTabName))
end

local function isStickyTabRestored(): boolean --[[ Line: 129 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: Data (ref)
	return Data ~= nil and (Data.status == "switched" or Data.status == "already_on_tab")
end

local function handleStickyTabEvent(ChannelName, Status)
	-- upvalues: StickyTabCountersModule (copy), Data (ref), v1 (ref), SelectTabByTypeModule (copy), FriendsChatTabNameModule (copy), isStickyTabRestored (copy), getTabType (copy)
	StickyTabCountersModule.reportRestored(ChannelName, Status)
	Data = { tabName = ChannelName, status = Status }
	local v3 = v1
	
	if v3 and isStickyTabRestored() then
		SelectTabByTypeModule(function(p1)
			-- upvalues: v3 (copy)
			return v3:dispatch(p1)
		end, {
			shouldReorderTabs = false,
			channelName = ChannelName,
			tabType = getTabType(ChannelName),
			textChannel = v3:getState().TextChannels.allTextChannels[ChannelName]
		})
	end
end

local function reportStabilizedTab(Stabilized_tab)
	-- upvalues: DelayedThread (ref), TextChatService (copy), SelectedTabName (ref), Data (ref), ExpChatSharedModule (copy), Copy (copy)
	local CurrentThread = DelayedThread
	
	if CurrentThread == nil then return end
	DelayedThread = nil
	
	if CurrentThread ~= coroutine.running() then
		task.cancel(CurrentThread)
	end
	local ChannelTabsConfiguration = TextChatService:FindFirstChildOfClass("ChannelTabsConfiguration")
	local Enabled = ChannelTabsConfiguration ~= nil and ChannelTabsConfiguration.Enabled
	ExpChatSharedModule.Analytics:TelemetryLogEvent(ExpChatSharedModule.Analytics.ExpChatTabStabilizedConfig, {
		intended_tab = (if SelectedTabName and not Enabled then "RBXGeneral" else SelectedTabName) or (if Data and Data.status ~= "other_experience" then Data.tabName else nil),
		stabilized_tab = Stabilized_tab
	}, Copy)
end

local function handleStabilizedTabEvent(Stabilized_tab1, p1)
	-- upvalues: v1 (ref), DelayedThread (ref), reportStabilizedTab (copy), HasUserSelectedTabModule (copy), Data (ref), Stabilized_tab (ref), SelectedTabName (ref)
	local v3 = v1
	
	if DelayedThread == nil or v3 == nil then return end
	if p1 == "timeLimit" then
		reportStabilizedTab(Stabilized_tab1)
		
		return
	end
	if Stabilized_tab1 == nil then return end
	if p1 == "start" and HasUserSelectedTabModule(v3) then
		reportStabilizedTab(Stabilized_tab1)
		
		return
	end
	if p1 == "selected" and ((Data == nil or Data.status ~= "switched" and Data.status ~= "already_on_tab") and HasUserSelectedTabModule(v3)) then
		reportStabilizedTab(Stabilized_tab)
		
		return
	end
	Stabilized_tab = Stabilized_tab1
	
	if SelectedTabName and Stabilized_tab1 == SelectedTabName then
		reportStabilizedTab(Stabilized_tab1)
	end
end

local function watchForTabChanges(p1)
	-- upvalues: FFlagExpChatUseChannelTabsStore (copy), GetChannelTabsStoreModule (copy), SignalsModule (copy), IsStickyTabRestoreEnabledModule (copy), PerUserAppStorageModule (copy), v1 (ref), DelayedThread (ref), Data (ref), HasUserSelectedTabModule (copy), reportStabilizedTab (copy), Stabilized_tab (ref), SelectedTabName (ref), Module (copy), v2 (ref), save (copy)
	if FFlagExpChatUseChannelTabsStore then
		local ChannelTabsStoreModule = GetChannelTabsStoreModule(false)
		local Effect = SignalsModule.createEffect(function(p2)
			-- upvalues: ChannelTabsStoreModule (copy), IsStickyTabRestoreEnabledModule (upval), PerUserAppStorageModule (upval), v1 (upval), DelayedThread (upval), Data (upval), HasUserSelectedTabModule (upval), reportStabilizedTab (upval), Stabilized_tab (upval), SelectedTabName (upval), save (upval)
			local SelectedTabName1 = ChannelTabsStoreModule.getSelectedTabName(p2)
			
			if SelectedTabName1 ~= nil then
				save(SelectedTabName1)
				local v3 = v1
				
				if DelayedThread ~= nil then
					if v3 == nil then return end
					if SelectedTabName1 == nil then return end
					if (Data == nil or Data.status ~= "switched" and Data.status ~= "already_on_tab") and HasUserSelectedTabModule(v3) then
						reportStabilizedTab(Stabilized_tab)
						
						return
					end
					Stabilized_tab = SelectedTabName1
					
					if SelectedTabName and SelectedTabName1 == SelectedTabName then
						reportStabilizedTab(SelectedTabName1)
					end
				end
			end
		end)
		ChannelTabsStoreModule.setOnChannelTabAdded(function(p2)
			-- upvalues: Module (upval)
			Module:goToStickyTab(p2)
		end)
		
		v2 = function()
			-- upvalues: Effect (copy), ChannelTabsStoreModule (copy)
			Effect()
			ChannelTabsStoreModule.setOnChannelTabAdded(nil)
		end
		
		return
	end
	local ChangedConnection = p1.changed:connect(function(Value, p2)
		-- upvalues: IsStickyTabRestoreEnabledModule (upval), PerUserAppStorageModule (upval), v1 (upval), DelayedThread (upval), Data (upval), HasUserSelectedTabModule (upval), reportStabilizedTab (upval), Stabilized_tab (upval), SelectedTabName (upval), save (upval)
		local SelectedTabName1 = Value.ChannelTabs.selectedTabName
		
		if SelectedTabName1 ~= nil and SelectedTabName1 ~= p2.ChannelTabs.selectedTabName then
			save(SelectedTabName1)
			local v3 = v1
			
			if DelayedThread ~= nil then
				if v3 == nil then return end
				if SelectedTabName1 == nil then return end
				if (Data == nil or Data.status ~= "switched" and Data.status ~= "already_on_tab") and HasUserSelectedTabModule(v3) then
					reportStabilizedTab(Stabilized_tab)
					
					return
				end
				Stabilized_tab = SelectedTabName1
				
				if SelectedTabName and SelectedTabName1 == SelectedTabName then
					reportStabilizedTab(SelectedTabName1)
				end
			end
		end
	end)
	
	v2 = function()
		-- upvalues: ChangedConnection (copy)
		ChangedConnection:disconnect()
	end
	
	local SelectedTabName1 = p1:getState().ChannelTabs.selectedTabName
	
	if SelectedTabName1 ~= nil then
		save(SelectedTabName1)
		local v3 = v1
		
		if DelayedThread ~= nil then
			if v3 == nil then return end
			if SelectedTabName1 == nil then return end
			if (Data == nil or Data.status ~= "switched" and Data.status ~= "already_on_tab") and HasUserSelectedTabModule(v3) then
				reportStabilizedTab(Stabilized_tab)
				
				return
			end
			Stabilized_tab = SelectedTabName1
			
			if SelectedTabName and SelectedTabName1 == SelectedTabName then
				reportStabilizedTab(SelectedTabName1)
			end
		end
	end
end

local function watchForDeveloperDefault()
	-- upvalues: TextChatService (copy), Data (ref), v1 (ref), HasUserSelectedTabModule (copy), handleStickyTabEvent (copy), SelectedTabName (ref), FFlagExpChatUseChannelTabsStore (copy), GetChannelTabsStoreModule (copy), DelayedThread (ref), Stabilized_tab (ref), reportStabilizedTab (copy), Connection (ref)
	local ChatInputBarConfiguration = TextChatService:FindFirstChildOfClass("ChatInputBarConfiguration")
	
	if ChatInputBarConfiguration ~= nil then
		local function onTargetChanged()
			-- upvalues: ChatInputBarConfiguration (copy), Data (upval), v1 (upval), HasUserSelectedTabModule (upval), handleStickyTabEvent (upval), SelectedTabName (upval), FFlagExpChatUseChannelTabsStore (upval), GetChannelTabsStoreModule (upval), DelayedThread (upval), Stabilized_tab (upval), reportStabilizedTab (upval)
			local TargetTextChannel = ChatInputBarConfiguration.TargetTextChannel
			
			if Data and (Data ~= nil and Data.status == "pending" and TargetTextChannel and TargetTextChannel.Name ~= "RBXGeneral" and TargetTextChannel.Name ~= Data.tabName) then
				local HasUserSelectedTabModule1 = v1 ~= nil and HasUserSelectedTabModule(v1)
				handleStickyTabEvent(Data.tabName, if HasUserSelectedTabModule1 then "other_tab_pinned" else "developer_default")
			end
			if TargetTextChannel and TargetTextChannel.Name ~= "RBXGeneral" and (v1 == nil or not HasUserSelectedTabModule(v1)) then
				SelectedTabName = TargetTextChannel.Name
				local v3 = v1
				local SelectedTabName1 = if v3 then if FFlagExpChatUseChannelTabsStore then GetChannelTabsStoreModule(false).getSelectedTabName(false) else v3:getState().ChannelTabs.selectedTabName else nil
				local v4 = v1
				
				if DelayedThread ~= nil then
					if v4 == nil then return end
					if SelectedTabName1 == nil then return end
					Stabilized_tab = SelectedTabName1
					
					if SelectedTabName and SelectedTabName1 == SelectedTabName then
						reportStabilizedTab(SelectedTabName1)
					end
				end
			end
		end
		
		onTargetChanged()
		Connection = ChatInputBarConfiguration:GetPropertyChangedSignal("TargetTextChannel"):Connect(onTargetChanged)
	end
end

function Module.start(p1, p2)
	-- upvalues: v1 (ref), ClockTime (ref), Data (ref), IsStickyTabRestoreEnabledModule (copy), readStickyTab (copy), StickyTabCountersModule (copy), DelayedThread (ref), ExpChatStickyTabTimeLimitSeconds (copy), FFlagExpChatUseChannelTabsStore (copy), GetChannelTabsStoreModule (copy), reportStabilizedTab (copy), HasUserSelectedTabModule (copy), Stabilized_tab (ref), SelectedTabName (ref), watchForDeveloperDefault (copy), watchForTabChanges (copy)
	p1:stop()
	v1 = p2
	ClockTime = os.clock()
	Data = if IsStickyTabRestoreEnabledModule() then readStickyTab() else nil
	
	if IsStickyTabRestoreEnabledModule() then
		StickyTabCountersModule.reportStarted(if Data then Data.tabName else nil, Data ~= nil and Data.status == "pending")
	end
	DelayedThread = task.delay(ExpChatStickyTabTimeLimitSeconds, function()
		-- upvalues: p2 (copy), FFlagExpChatUseChannelTabsStore (upval), GetChannelTabsStoreModule (upval), v1 (upval), DelayedThread (upval), reportStabilizedTab (upval)
		local SelectedTabName = if FFlagExpChatUseChannelTabsStore then GetChannelTabsStoreModule(false).getSelectedTabName(false) else p2:getState().ChannelTabs.selectedTabName
		local v3 = v1
		
		if DelayedThread ~= nil then
			if v3 == nil then return end
			reportStabilizedTab(SelectedTabName)
		end
	end)
	local SelectedTabName1 = if FFlagExpChatUseChannelTabsStore then GetChannelTabsStoreModule(false).getSelectedTabName(false) else p2:getState().ChannelTabs.selectedTabName
	local v3 = v1
	
	if DelayedThread ~= nil and v3 ~= nil and SelectedTabName1 ~= nil then
		if HasUserSelectedTabModule(v3) then
			reportStabilizedTab(SelectedTabName1)
		else
			Stabilized_tab = SelectedTabName1
			
			if SelectedTabName and SelectedTabName1 == SelectedTabName then
				reportStabilizedTab(SelectedTabName1)
			end
		end
	end
	watchForDeveloperDefault()
	watchForTabChanges(p2)
	
	if Data and (Data ~= nil and Data.status == "pending") then
		p1:goToStickyTab(Data.tabName)
	end
end

function Module:goToStickyTab(ChannelName)
	-- upvalues: v1 (ref), Data (ref), FFlagExpChatUseChannelTabsStore (copy), GetChannelTabsStoreModule (copy), ClockTime (ref), ExpChatStickyTabTimeLimitSeconds (copy), handleStickyTabEvent (copy), HasUserSelectedTabModule (copy), isStickyTabPending (copy), getAllChannelTabs (copy)
	local v3 = v1
	
	if isStickyTabPending(ChannelName) and v3 ~= nil and getAllChannelTabs(v3)[ChannelName] then
		local IsExpChatStickyTabTimeLimitSecondsBelow = ExpChatStickyTabTimeLimitSeconds < os.clock() - ClockTime
		task.defer(function()
			-- upvalues: v1 (upval), v3 (copy), ChannelName (copy), Data (upval), FFlagExpChatUseChannelTabsStore (upval), GetChannelTabsStoreModule (upval), handleStickyTabEvent (upval), IsExpChatStickyTabTimeLimitSecondsBelow (copy), HasUserSelectedTabModule (upval), getAllChannelTabs (upval)
			if v1 ~= v3 or (Data == nil or (Data.status ~= "pending" or ChannelName ~= nil and Data.tabName ~= ChannelName)) then return end
			if not getAllChannelTabs(v3)[ChannelName] then
				handleStickyTabEvent(ChannelName, "tab_removed")
				
				return
			end
			if IsExpChatStickyTabTimeLimitSecondsBelow then
				handleStickyTabEvent(ChannelName, "too_late")
				
				return
			end
			local IsChannelNameMatch = (if FFlagExpChatUseChannelTabsStore then GetChannelTabsStoreModule(false).getSelectedTabName(false) else v3:getState().ChannelTabs.selectedTabName) == ChannelName
			
			if IsChannelNameMatch or not HasUserSelectedTabModule(v3) then
				handleStickyTabEvent(ChannelName, if IsChannelNameMatch then "already_on_tab" else "switched")
			else
				handleStickyTabEvent(ChannelName, "other_tab_pinned")
			end
		end)
	end
end

function Module:stop()
	-- upvalues: Data (ref), SelectedTabName (ref), Stabilized_tab (ref), DelayedThread (ref), v1 (ref), Connection (ref), v2 (ref)
	Data = nil
	SelectedTabName = nil
	Stabilized_tab = nil
	
	if DelayedThread then
		task.cancel(DelayedThread)
		DelayedThread = nil
	end
	v1 = nil
	
	if Connection then
		Connection:Disconnect()
		Connection = nil
	end
	local Callback: () -> () = v2
	
	if Callback then
		v2 = nil
		Callback()
	end
end

return Module