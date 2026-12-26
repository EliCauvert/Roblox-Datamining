-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.8ms ]]

local AppStorageService = game:GetService("AppStorageService")
local HttpService = game:GetService("HttpService")
local Parent = script.Parent
local AnalyticsServiceModule = require(Parent.analytics.analyticsService)
local DependenciesModule = require(Parent.dependencies)
local NotificationSnoozedSignal = require(Parent.Signals).NotificationSnoozedSignal
local TypeModule = require(Parent.type)
local Cryo = DependenciesModule.Cryo
local LocalStorage = DependenciesModule.LocalStorage
local NotificationModalsManager = DependenciesModule.NotificationModalsManager
local FFlagKeepSideSheetOpenBesideMenu = DependenciesModule.SharedFlags.FFlagKeepSideSheetOpenBesideMenu
local Images = DependenciesModule.UIBlox.App.ImageSet.Images
local LocalStorageKey = LocalStorage.Enums.LocalStorageKey
local Module = {}
Module.__index = Module

function Module:_batchNotificationAction(p1, Mute)
	-- upvalues: TypeModule (copy), NotificationSnoozedSignal (copy), FFlagKeepSideSheetOpenBesideMenu (copy)
	local NotificationType = if type(p1.notificationType) == "table" then p1.notificationType else { p1.notificationType }
	
	for _, Value in ipairs(NotificationType) do
		if Mute == TypeModule.SnoozeActionEnum.Mute then
			self.snoozedNotificationTypes[Value] = {
				durationMinutes = p1.durationMinutes,
				snoozedTimestampMs = DateTime.now().UnixTimestampMillis
			}
		elseif Mute == TypeModule.SnoozeActionEnum.Unmute and self.snoozedNotificationTypes[Value] then
			self.snoozedNotificationTypes[Value] = nil
		end
	end
	self:_updateAppStorage()
	local Context = p1.context or ""
	
	for _, NotificationType1 in ipairs(NotificationType) do
		self._eventStream.sendEventDeferred(Context, "notificationSnoozedEvent", {
			action_type = Mute,
			duration_minutes = p1.durationMinutes,
			notification_type = NotificationType1
		})
		NotificationSnoozedSignal:fire({
			actionType = Mute,
			context = p1.context,
			durationMinutes = p1.durationMinutes,
			notificationType = NotificationType1
		})
	end
	if p1.modalMessage and p1.modalMessage ~= "" then
		self:_showNotificationsModal(p1.modalMessage, if FFlagKeepSideSheetOpenBesideMenu then p1.displayOrder else nil)
	end
end

function Module:_isExpiredSnooze(): boolean
	return self.durationMinutes ~= -1 and self.durationMinutes * 60 <= (DateTime.now().UnixTimestampMillis - self.snoozedTimestampMs) / 1000
end

function Module:_showNotificationsModal(ToastTitle, DisplayOrder)
	-- upvalues: NotificationModalsManager (copy), Images (copy), FFlagKeepSideSheetOpenBesideMenu (copy)
	NotificationModalsManager.SetUIBloxToast({
		iconImage = Images["icons/common/notificationOn"],
		toastTitle = ToastTitle
	}, if FFlagKeepSideSheetOpenBesideMenu then DisplayOrder else nil)
end

function Module:_updateAppStorage()
	-- upvalues: LocalStorageKey (copy), HttpService (copy)
	self._appStorageService:SetItem(LocalStorageKey.SnoozedNotificationTypesLocalStorageKey, HttpService:JSONEncode(self.snoozedNotificationTypes))
	self._appStorageService:Flush()
end

function Module:unmuteNotification(p2)
	-- upvalues: TypeModule (copy)
	self:_batchNotificationAction(p2, TypeModule.SnoozeActionEnum.Unmute)
end

function Module:snoozeNotification(p2)
	-- upvalues: TypeModule (copy)
	self:_batchNotificationAction(p2, TypeModule.SnoozeActionEnum.Mute)
end

function Module:isSnoozedNotificationType(p2): boolean
	-- upvalues: Cryo (copy)
	if not self.snoozedNotificationTypes[p2] then
		return false
	elseif self._isExpiredSnooze(self.snoozedNotificationTypes[p2]) then
		self.snoozedNotificationTypes = Cryo.Dictionary.omit(self.snoozedNotificationTypes, p2)
		self:_updateAppStorage()
		
		return false
	else
		return true
	end
end

function Module.new(_appStorageService)
	-- upvalues: AnalyticsServiceModule (copy), Module (copy), LocalStorageKey (copy), HttpService (copy)
	local Data = {
		_appStorageService = _appStorageService,
		_eventStream = AnalyticsServiceModule.EventStream,
		snoozedNotificationTypes = {}
	}
	setmetatable(Data, Module)
	local T = {}
	local SnoozedNotificationTypes = {}
	local Flag = false
	local Success, Result = pcall(function()
		-- upvalues: Data (copy), LocalStorageKey (upval)
		return Data._appStorageService:GetItem(LocalStorageKey.SnoozedNotificationTypesLocalStorageKey)
	end)
	
	if Success and Result ~= "" then
		local Success1, Result1 = pcall(function()
			-- upvalues: HttpService (upval), Result (copy)
			return HttpService:JSONDecode(Result)
		end)
		
		if Success1 then
			T = Result1
		end
	end
	for i, Value in pairs(T) do
		if Data._isExpiredSnooze(Value) then
			Flag = true
		else
			SnoozedNotificationTypes[i] = Value
		end
	end
	Data.snoozedNotificationTypes = SnoozedNotificationTypes
	
	if Flag then
		Data:_updateAppStorage()
	end
	return Data
end

Module.default = Module.new(AppStorageService)

return Module