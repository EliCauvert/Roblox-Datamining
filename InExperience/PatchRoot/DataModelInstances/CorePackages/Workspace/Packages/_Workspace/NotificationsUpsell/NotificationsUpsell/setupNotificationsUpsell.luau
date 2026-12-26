-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.5ms ]]

local Parent = script.Parent.Parent
local NotificationModalsManagerModule = require(Parent.NotificationModalsManager)
local NotificationsUpsellModalModule = require(script.Parent.Components.NotificationsUpsellModal)
local GetGameNameAndDescriptionFunction = require(Parent.GameDetailRodux).GetGameNameAndDescription
local FFlagLuaAppDefaultHttpRetry = require(Parent.SharedFlags).FFlagLuaAppDefaultHttpRetry
local SendEventDeferredFunction = require(Parent.NotificationsCommon).sendEventDeferred
local ModalEventConstantsModule = require(script.Parent.Analytics.ModalEventConstants)
local HttpRequestModule = require(Parent.HttpRequest)
local ConfigResult = HttpRequestModule.config({
	requestFunction = HttpRequestModule.requestFunctions.HttpRbxApi,
	maxRetryCount = if FFlagLuaAppDefaultHttpRetry then game:DefineFastInt("SetupNotificationsUpsellHttpRetryCount", 4) else nil
})
local NotificationsUpsellDisableBackgroundDismiss = game:DefineFastFlag("NotificationsUpsellDisableBackgroundDismiss", false)

local function openModal(ExperienceId)
	-- upvalues: SendEventDeferredFunction (copy), ModalEventConstantsModule (copy), NotificationModalsManagerModule (copy), GetGameNameAndDescriptionFunction (copy), ConfigResult (copy), NotificationsUpsellModalModule (copy), NotificationsUpsellDisableBackgroundDismiss (copy)
	local function CloseCallback()
		-- upvalues: SendEventDeferredFunction (upval), ModalEventConstantsModule (upval), ExperienceId (copy)
		game:GetService("ExperienceNotificationService"):InvokeOptInPromptClosed()
		SendEventDeferredFunction(ModalEventConstantsModule.ModalContext, ModalEventConstantsModule.OptInEventName, {
			[ModalEventConstantsModule.ActionType] = ModalEventConstantsModule.Closed,
			[ModalEventConstantsModule.UniverseId] = ExperienceId
		})
	end
	
	local function CloseModal()
		-- upvalues: NotificationModalsManagerModule (upval)
		NotificationModalsManagerModule.CloseModal("UENUpsell")
	end
	
	local Enabled = false
	local v1 = nil
	
	if ExperienceId ~= "0" and ExperienceId ~= "" then
		Enabled, v12 = GetGameNameAndDescriptionFunction(ConfigResult, ExperienceId):andThen(function(Result)
			return Result and Result.Name
		end, function()
			return nil
		end):await()
	end
	SendEventDeferredFunction(ModalEventConstantsModule.ModalContext, ModalEventConstantsModule.OptInEventName, {
		[ModalEventConstantsModule.ActionType] = ModalEventConstantsModule.Opened,
		[ModalEventConstantsModule.UniverseId] = ExperienceId
	})
	NotificationModalsManagerModule.OpenModal("UENUpsell", NotificationsUpsellModalModule, {
		CloseCallback = CloseCallback,
		Props = {
			CloseModal = CloseModal,
			ExperienceId = ExperienceId,
			ExperienceName = if Enabled then v1 else nil
		},
		DisableBackgroundDismiss = if NotificationsUpsellDisableBackgroundDismiss then true else nil
	})
end

return function()
	-- upvalues: openModal (copy)
	game:GetService("ExperienceNotificationService").PromptOptInRequested:Connect(function()
		-- upvalues: openModal (upval)
		openModal((tostring(game.GameId)))
	end)
end