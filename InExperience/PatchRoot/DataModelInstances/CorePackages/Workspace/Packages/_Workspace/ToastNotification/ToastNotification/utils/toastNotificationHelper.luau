-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 5.6ms ]]

local UserInputService = game:GetService("UserInputService")
local GuiService = game:GetService("GuiService")
local Parent = script.Parent.Parent
local Parent1 = Parent.Parent
local TypeModule = require(Parent.type)
local ConstantsModule = require(Parent.constants)
local DependenciesModule = require(Parent.dependencies)
local LoggerModule = require(Parent.Logger)
local Cryo = DependenciesModule.Cryo
local TimeTrigger = DependenciesModule.ToastNotificationProtocolEnums.TimeTrigger
local FFlagFriendshipNotifsUseSendrExperiment = require(Parent1.SharedFlags).FFlagFriendshipNotifsUseSendrExperiment

local function v11(List, p1) --[[ Line: 43 | Recovered 1 call inlined by the compiler ]]
	if List then
		table.insert(List, p1)
		
		return List
	else
		return { p1 }
	end
end

local function v12(VisualItems): string --[[ Line: 55 | Recovered 1 call inlined by the compiler ]]
	return if VisualItems.button == nil then if VisualItems.textBody == nil then if VisualItems.thumbnail == nil then if VisualItems.metaAction == nil then if VisualItems.singleMetaAction == nil then "unknown" else "singleMetaAction" else "metaAction" else "thumbnail" else "textBody" else "button"
end

local function v13(State)
	-- upvalues: v11 (copy), v12 (copy)
	if not State then
		return nil
	end
	local VisualItems = {
		button = nil,
		textBody = nil,
		thumbnail = nil,
		metaAction = nil,
		singleMetaAction = nil
	}
	
	for _, VisualItem in ipairs(State.visualItems) do
		local Str: string = v12(VisualItem)
		
		if Str ~= "unknown" then
			local VisualItem1 = VisualItems[Str]
			local VisualItemEntry = VisualItem[Str]
			local v1 = v11(VisualItem1, VisualItemEntry)
			VisualItems[Str] = v1
		end
	end
	return {
		layoutKey = State.layoutKey,
		name = State.name,
		timeOnScreenMs = State.timeOnScreenMs,
		visualItems = VisualItems
	}
end

local PositionConfig = {
	positionX = 1,
	positionXOffset = -5,
	positionY = 0,
	anchorX = 1,
	anchorY = 0
}
local PositionConfig1 = {
	positionX = 1,
	positionXOffset = 20,
	positionY = 0,
	anchorX = 0,
	anchorY = 0
}
local PositionConfig2 = {
	positionX = 0.5,
	positionXOffset = 0,
	positionY = 0,
	anchorX = 0.5,
	anchorY = 0
}
local PositionConfig3 = {
	positionX = 0.5,
	positionXOffset = 0,
	positionY = 0,
	anchorX = 0.5,
	anchorY = 1
}
local _Vector2 = Vector2.new(800, 600)

local function v19(p1) --[[ Line: 159 | Recovered 2 calls inlined by the compiler ]]
	-- upvalues: ConstantsModule (copy)
	return p1.Y * (ConstantsModule.FRRToastPosition.NotificationFrameTopScale + ConstantsModule.FRRToastPosition.NotificationFrameHeightScale) - ConstantsModule.FRRToastPosition.NotificationRightInset
end

local function v20(p1)
	-- upvalues: ConstantsModule (copy), v19 (copy)
	return -ConstantsModule.FRRToastPosition.NotificationRightInset, v19(p1) - p1.Y
end

local function v21(p1, p2, p3)
	-- upvalues: ConstantsModule (copy), v19 (copy)
	local PositionYOffset = v19(p3) - p3.Y
	local PositionInfo = {
		positionX = 1,
		positionY = 1,
		anchorX = 1,
		anchorY = 1,
		positionXOffset = -ConstantsModule.FRRToastPosition.NotificationRightInset,
		positionYOffset = PositionYOffset
	}
	local PositionInfo1 = {
		positionX = 1,
		positionXOffset = 20,
		positionY = 1,
		anchorX = 0,
		anchorY = 1,
		positionYOffset = PositionYOffset
	}
	
	return if p1 then PositionInfo elseif p2 then PositionInfo else PositionInfo1
end

return {
	calculateToastPosition = function(p1, p2, PositionYOffset, p3, p4, p5)
		-- upvalues: FFlagFriendshipNotifsUseSendrExperiment (copy), _Vector2 (copy), v21 (copy), GuiService (copy), Cryo (copy), PositionConfig (copy), PositionConfig2 (copy), PositionConfig1 (copy), PositionConfig3 (copy)
		if FFlagFriendshipNotifsUseSendrExperiment and p4 == "legacyBottomRight" then
			return (v21(p1, p3, p5 or (workspace.CurrentCamera and workspace.CurrentCamera.ViewportSize or _Vector2)))
		end
		local GuiInset = if GuiService then GuiService:GetGuiInset() else Vector2.new(0, 0)
		local NewY: number = if GuiService then GuiInset.Y + 20 else 60
		
		if p1 then
			if p2 then
				return Cryo.Dictionary.union(PositionConfig, { positionYOffset = PositionYOffset })
			else
				return Cryo.Dictionary.union(PositionConfig2, { positionYOffset = PositionYOffset + GuiInset.Y })
			end
		elseif p2 then
			if p3 then
				return Cryo.Dictionary.union(PositionConfig, { positionYOffset = PositionYOffset })
			else
				return Cryo.Dictionary.union(PositionConfig1, { positionYOffset = PositionYOffset })
			end
		elseif p3 then
			return Cryo.Dictionary.union(PositionConfig2, { positionYOffset = PositionYOffset + GuiInset.Y })
		else
			return Cryo.Dictionary.union(PositionConfig3, { positionYOffset = -1 * NewY })
		end
	end,
	getNotificationScript2LegacyToastOffsets = if FFlagFriendshipNotifsUseSendrExperiment then v20 else nil,
	calculateTimeRemaining = function(TimerFromCardData, p1, p2): number
		-- upvalues: TimeTrigger (copy)
		local p3 = p1 or DateTime.now().UnixTimestampMillis
		local p4 = p2 or DateTime.now().UnixTimestampMillis
		
		return (math.max(if TimerFromCardData.trigger == TimeTrigger.OnReceive then TimerFromCardData.timespanMs - (DateTime.now().UnixTimestampMillis - p3) elseif TimerFromCardData.trigger == TimeTrigger.OnDisplay then TimerFromCardData.timespanMs - (DateTime.now().UnixTimestampMillis - p4) else 0, 0))
	end,
	getDeviceOrientation = function(Vector)
		-- upvalues: TypeModule (copy)
		return if Vector.Y < Vector.X then TypeModule.DeviceOrientationEnum.Landscape else TypeModule.DeviceOrientationEnum.Portrait
	end,
	getNotificationSize = function(p1, p2: number): UDim2
		-- upvalues: ConstantsModule (copy)
		if p2 < ConstantsModule.FullWidthDeviceThreshold then
			return UDim2.new(0, p2 - 24, 0, 0)
		elseif not p1 then
			return UDim2.new(0, ConstantsModule.InAppToastWidth, 0, 0)
		elseif p2 < ConstantsModule.CompactCardThreashold then
			return UDim2.new(0, ConstantsModule.InExperienceToastWidth, 0, 0)
		else
			return UDim2.new(0, ConstantsModule.InAppToastWidth, 0, 0)
		end
	end,
	marshalNotificationData = function(p1)
		-- upvalues: v13 (copy)
		local Data = {
			currentState = p1.content.currentState,
			notificationType = p1.content.notificationType,
			id = p1.content.id,
			priority = p1.content.priority,
			clientEventsPayload = p1.content.clientEventsPayload,
			deliverTimestamp = p1.deliverTimestamp,
			notificationReceivedTimestampMs = p1.notificationReceivedTimestampMs,
			timers = p1.content.timers,
			luaNotifInfo = p1.luaNotifInfo
		}
		
		if p1.content.states then
			Data.state = v13(p1.content.states[p1.content.currentState])
		end
		return Data
	end,
	isToastToRight = function(Landscape): boolean
		-- upvalues: TypeModule (copy)
		return Landscape == TypeModule.DeviceOrientationEnum.Landscape
	end,
	isDesktopDevice = function(): boolean
		-- upvalues: UserInputService (copy)
		local None = Enum.Platform.None
		pcall(function()
			-- upvalues: None (ref), UserInputService (upval)
			None = UserInputService:GetPlatform()
		end)
		
		return None == Enum.Platform.Windows or (None == Enum.Platform.OSX or None == Enum.Platform.UWP)
	end,
	getNearestWholeNumber = function(Value: number): number
		return if Value % 1 < 0.5 then math.floor(Value) else math.ceil(Value)
	end,
	getTimerFromCardData = function(p1, p2)
		-- upvalues: LoggerModule (copy), TimeTrigger (copy)
		if p1 and p1.timers and p1.timers[p2] then
			return p1.timers[p2]
		else
			LoggerModule:warning("timerKey {} not found in list of timers. Using default.", p2)
			
			return { timespanMs = 0, trigger = TimeTrigger.OnDisplay }
		end
	end,
	fireEvent = function(p1, p2)
		p1.sendEventDeferred("ToastNotification", "toastNotificationClientEvent", p2)
	end,
	isUserThumbnail = function(p1): boolean
		-- upvalues: TypeModule (copy)
		return p1.idType == TypeModule.SENDERThumbnailTypeEnum.User or p1.idType == TypeModule.SENDERThumbnailTypeEnum.AvatarImageUrl
	end
}