local IXPService = game:GetService("IXPService")
local ExpChat = script:FindFirstAncestor("ExpChat")
local Parent = ExpChat.Parent
local ExpChatSharedModule = require(Parent.ExpChatShared)
local SignalsModule = require(Parent.Signals)
local _ = require(Parent.ChatUIPrimitives.Typing)
local ExpChatTypingIndicatorsExperimentation = require(Parent.SocialExperiments).ExpChatTypingIndicatorsExperimentation
local FFlagExpChatUseChannelTabsStore = require(Parent.SharedFlags).FFlagExpChatUseChannelTabsStore
local ChatWindowTypingExposureStateModule = require(script.Parent.ChatWindowTypingExposureState)
local GetChannelTabsStoreModule = require(ExpChat.Stores.GetChannelTabsStore)
local GetChatStatusStoreModule = require(ExpChat.Stores.GetChatStatusStore)
local GetTransparencyStoreModule = require(ExpChat.Stores.GetTransparencyStore)
local ConfigModule = require(ExpChat.Config)
local FFlagExpChatWindowStatusEventFixesModule = require(ExpChat.Flags.FFlagExpChatWindowStatusEventFixes)
local IsChatRegionLockedModule = require(ExpChat.isChatRegionLocked)
local IsShownInChatWindowModule = require(ExpChat.isShownInChatWindow)
local IsUserChatEnabledModule = require(ExpChat.isUserChatEnabled)

local function hasOtherTyperShown(p1): boolean
	-- upvalues: IsShownInChatWindowModule (copy)
	for i in p1.getTypers(false) do
		if IsShownInChatWindowModule(i) then
			for _, value in p1.displayedTypers(i)(false) do
				if value ~= p1.localUserId then
					return true
				end
			end
		end
	end
	return false
end

local function _()
	-- upvalues: ExpChatSharedModule (copy), IsChatRegionLockedModule (copy)
	local Store = ExpChatSharedModule.context.store
	
	if Store == nil then
		return false
	else
		local ChatVisibility = Store:getState().ChatVisibility
		
		return ChatVisibility.isChatWindowEnabled.value or not IsChatRegionLockedModule() and ChatVisibility.isChatInputBarEnabled.value
	end
end

return function(p2)
	-- upvalues: ExpChatTypingIndicatorsExperimentation (copy), ExpChatSharedModule (copy), IsChatRegionLockedModule (copy), FFlagExpChatWindowStatusEventFixesModule (copy), GetTransparencyStoreModule (copy), ConfigModule (copy), IsUserChatEnabledModule (copy), GetChatStatusStoreModule (copy), hasOtherTyperShown (copy), ChatWindowTypingExposureStateModule (copy), SignalsModule (copy), FFlagExpChatUseChannelTabsStore (copy), GetChannelTabsStoreModule (copy), IXPService (copy)
	if not ExpChatTypingIndicatorsExperimentation.isTypingFlagEnabled() then
		return function() end
	end
	local LogTypingExposureResult = false
	local ClockTime = os.clock()
	local Store = ExpChatSharedModule.context.store
	local v1 = nil
	
	if Store == nil then
		v1 = false
	else
		local ChatVisibility = Store:getState().ChatVisibility
		v1 = ChatVisibility.isChatWindowEnabled.value or not IsChatRegionLockedModule() and ChatVisibility.isChatInputBarEnabled.value
	end
	local ClockTime1: number = ClockTime
	
	local function _()
		-- upvalues: ExpChatSharedModule (upval), IsChatRegionLockedModule (upval), FFlagExpChatWindowStatusEventFixesModule (upval), v1 (ref), ClockTime1 (ref)
		local Store = ExpChatSharedModule.context.store
		local v2 = nil
		
		if Store == nil then
			v2 = false
		else
			local ChatVisibility = Store:getState().ChatVisibility
			v2 = ChatVisibility.isChatWindowEnabled.value or not IsChatRegionLockedModule() and ChatVisibility.isChatInputBarEnabled.value
		end
		if FFlagExpChatWindowStatusEventFixesModule and v2 and not v1 then
			ClockTime1 = os.clock()
		end
		v1 = v2
	end
	
	local function isTextFaded(): boolean
		-- upvalues: GetTransparencyStoreModule (upval), ClockTime (copy), ClockTime1 (ref), ConfigModule (upval)
		local TransparencyStoreModule = GetTransparencyStoreModule(false)
		
		return not TransparencyStoreModule.getIsFocused(false) and ConfigModule.ChatWindowTextFadeOutTime <= os.clock() - math.max(ClockTime, ClockTime1, TransparencyStoreModule.getLastActivity(false), TransparencyStoreModule.getLastMessageActivity(false))
	end
	
	local function check()
		-- upvalues: ExpChatSharedModule (upval), IsChatRegionLockedModule (upval), FFlagExpChatWindowStatusEventFixesModule (upval), v1 (ref), ClockTime1 (ref), LogTypingExposureResult (ref), IsUserChatEnabledModule (upval), GetChatStatusStoreModule (upval), ExpChatTypingIndicatorsExperimentation (upval), hasOtherTyperShown (upval), p2 (copy), isTextFaded (copy), ChatWindowTypingExposureStateModule (upval)
		local Store = ExpChatSharedModule.context.store
		local v2 = nil
		
		if Store == nil then
			v2 = false
		else
			local ChatVisibility = Store:getState().ChatVisibility
			v2 = ChatVisibility.isChatWindowEnabled.value or not IsChatRegionLockedModule() and ChatVisibility.isChatInputBarEnabled.value
		end
		if FFlagExpChatWindowStatusEventFixesModule and v2 and not v1 then
			ClockTime1 = os.clock()
		end
		v1 = v2
		
		if LogTypingExposureResult then return end
		local IsUserChatEnabledModule1 = IsUserChatEnabledModule(GetChatStatusStoreModule(false).getChatStatus(false))
		
		if not ExpChatTypingIndicatorsExperimentation.isTypingEnabled(IsUserChatEnabledModule1) then return end
		if hasOtherTyperShown(p2) and not isTextFaded() then
			LogTypingExposureResult = ExpChatTypingIndicatorsExperimentation.logTypingExposure(IsUserChatEnabledModule1)
			ChatWindowTypingExposureStateModule.setHasLogged(LogTypingExposureResult)
		end
	end
	
	local Effect = SignalsModule.createEffect(function(p3)
		-- upvalues: p2 (copy), FFlagExpChatUseChannelTabsStore (upval), GetChannelTabsStoreModule (upval), GetTransparencyStoreModule (upval), check (copy)
		for i in p2.getTypers(p3) do
			p2.displayedTypers(i)(p3)
		end
		if FFlagExpChatUseChannelTabsStore then
			GetChannelTabsStoreModule(false).getSelectedTabName(p3)
		end
		local TransparencyStoreModule = GetTransparencyStoreModule(p3)
		TransparencyStoreModule.getLastActivity(p3)
		TransparencyStoreModule.getLastMessageActivity(p3)
		TransparencyStoreModule.getIsFocused(p3)
		check()
	end)
	local Store1 = ExpChatSharedModule.context.store
	local ChangedConnection = if Store1 then Store1.changed:connect(check) else nil
	local OnUserLayerLoadingStatusChangedConnection = IXPService.OnUserLayerLoadingStatusChanged:Connect(check)
	
	return function()
		-- upvalues: Effect (copy), OnUserLayerLoadingStatusChangedConnection (copy), ChangedConnection (copy)
		Effect()
		OnUserLayerLoadingStatusChangedConnection:Disconnect()
		
		if ChangedConnection then
			ChangedConnection:disconnect()
		end
	end
end