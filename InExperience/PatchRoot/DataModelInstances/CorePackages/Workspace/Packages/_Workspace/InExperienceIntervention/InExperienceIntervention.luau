-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.2ms ]]

local CoreGui = game:GetService("CoreGui")
local Parent = script.Parent
local UIBloxModule = require(Parent.UIBlox)
local RobloxReplicatedStorage = game:GetService("RobloxReplicatedStorage")
local LocalizationService = game:GetService("LocalizationService")
local Localization = require(Parent.InExperienceLocales).Localization
local LocalizationProvider = require(Parent.Localization).LocalizationProvider
local Images = UIBloxModule.App.ImageSet.Images
local NotificationModalsManagerModule = require(Parent.NotificationModalsManager)
local RoactModule = require(Parent.Roact)
local FoundationModule = require(Parent.Foundation)
local AppStyleProvider = require(Parent.UIBlox).App.Style.AppStyleProvider
local LayerCollectorProvider = require(Parent.UIBlox).Core.Layout.LayerCollector.LayerCollectorProvider
local InExperienceInterventionContainerModule = require(script.InExperienceInterventionContainer)
local FoundationProvider = FoundationModule.FoundationProvider
local InterventionPlacement = require(Parent.InterventionShared).Contexts.InterventionPlacement
local Constants = require(Parent.InterventionShared).Utils.Constants
local T = {}
local InExperienceInterventionDisplayOrder = game:DefineFastInt("InExperienceInterventionDisplayOrder", 6)

if game:DefineFastFlag("FFlagTimeoutRemoteEvent", false) then
	RobloxReplicatedStorage:WaitForChild("TimeoutChatAttempt", math.huge).OnClientEvent:Connect(function(p1, p2)
		-- upvalues: NotificationModalsManagerModule (copy), Images (copy)
		NotificationModalsManagerModule.SetUIBloxToast({
			toastTitle = "Test Chat Timeout RemoteEvent",
			iconImage = Images["icons/status/error_large"],
			toastSubtitle = `startTime: {p1}, duration: {p2}`,
			sequenceNumber = DateTime.now().UnixTimestamp,
			iconSize = Vector2.new(36, 36)
		})
	end)
end
function T.new()
	-- upvalues: T (copy), RoactModule (copy), InExperienceInterventionDisplayOrder (copy), LayerCollectorProvider (copy), LocalizationProvider (copy), Localization (copy), LocalizationService (copy), InterventionPlacement (copy), Constants (copy), FoundationProvider (copy), AppStyleProvider (copy), InExperienceInterventionContainerModule (copy), CoreGui (copy)
	local Meta = setmetatable({}, T)
	Meta.root = RoactModule.createElement("ScreenGui", { DisplayOrder = InExperienceInterventionDisplayOrder }, {
		LayerCollectorProvider = RoactModule.createElement(LayerCollectorProvider, {}, {
			LocalizationProvider = RoactModule.createElement(LocalizationProvider, {
				localization = Localization.new(LocalizationService.RobloxLocaleId)
			}, {
				InterventionPlacementProvider = RoactModule.createElement(InterventionPlacement.Provider, { value = Constants.InterventionPlacementType.InExperience }, {
					FoundationProvider = RoactModule.createElement(FoundationProvider, { colorMode = "Dark" }, {
						StyleProvider = RoactModule.createElement(AppStyleProvider, { style = { themeName = "dark", fontName = "gotham" } }, {
							Container = RoactModule.createElement(InExperienceInterventionContainerModule, {})
						})
					})
				})
			})
		})
	})
	Meta.element = RoactModule.mount(Meta.root, CoreGui, "InExperienceInterventionApp")
	
	return Meta
end

return T.new()