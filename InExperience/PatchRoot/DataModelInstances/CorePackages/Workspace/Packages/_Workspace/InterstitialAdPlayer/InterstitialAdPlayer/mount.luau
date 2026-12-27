local CoreGui = game:GetService("CoreGui")
local InterstitialAdPlayer = script:FindFirstAncestor("InterstitialAdPlayer")
local Parent = InterstitialAdPlayer.Parent
local FoundationModule = require(Parent.Foundation)
local ReactModule = require(Parent.React)
local ReactRobloxModule = require(Parent.ReactRoblox)
local AdSessionModule = require(InterstitialAdPlayer.AdSession)
local EnvironmentModule = require(InterstitialAdPlayer.Environment)
local InterstitialAdPlayerContainerModule = require(InterstitialAdPlayer.Player.InterstitialAdPlayerContainer)
local ProvidersModule = require(InterstitialAdPlayer.Providers)
local _ = require(InterstitialAdPlayer.types)
local FFlagLuaAppInterstitialAdCreativeFieldsModule = require(InterstitialAdPlayer.Flags.FFlagLuaAppInterstitialAdCreativeFields)
local FFlagLuaAppInterstitialAdPlayerR5Module = require(InterstitialAdPlayer.Flags.FFlagLuaAppInterstitialAdPlayerR5)
local FFlagLuaAppStudioPrerollAdSimulationModule = require(InterstitialAdPlayer.Flags.FFlagLuaAppStudioPrerollAdSimulation)

local function _(Name, DisplayOrder, ScreenInsets)
	-- upvalues: CoreGui (copy)
	local ScreenGui = Instance.new("ScreenGui")
	ScreenGui.Name = Name
	ScreenGui.DisplayOrder = DisplayOrder
	ScreenGui.IgnoreGuiInset = true
	ScreenGui.ResetOnSpawn = false
	ScreenGui.ScreenInsets = ScreenInsets
	ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
	ScreenGui.Parent = CoreGui
	
	return ScreenGui
end

local function OverlayStyleLink(p1)
	-- upvalues: FoundationModule (copy), ReactRobloxModule (copy), ReactModule (copy)
	return ReactRobloxModule.createPortal(ReactModule.createElement("StyleLink", { StyleSheet = FoundationModule.Hooks.useStyleSheet() }), p1.overlayGui)
end

local function missingField(p1)
	if type(p1.video) ~= "string" or p1.video == "" then
		return "video"
	elseif type(p1.creativeAssetId) == "string" and p1.creativeAssetId ~= "" then
		local TrackingData = p1.trackingData
		
		return if type(TrackingData) == "table" and type(TrackingData.encryptedAdTrackingData) == "string" and TrackingData.encryptedAdTrackingData ~= "" and type(TrackingData.encryptionMetadata) == "string" and TrackingData.encryptionMetadata ~= "" then nil else "trackingData"
	else
		return "creativeAssetId"
	end
end

local List = {}

if FFlagLuaAppInterstitialAdPlayerR5Module then
	table.insert(List, "advertiserLogo")
end
if FFlagLuaAppInterstitialAdCreativeFieldsModule then
	table.insert(List, "endCardTitle")
	table.insert(List, "displayUrl")
end
local function withShownStringsChecked(Tbl)
	-- upvalues: List (copy)
	local Config = Tbl.config
	local Config1 = nil
	
	for _, value in List do
		local Entry = Config[value]
		
		if Entry ~= nil and (type(Entry) ~= "string" or Entry == "") then
			local Config1_1 = Config1 or table.clone(Config)
			Config1_1[value] = nil
			Config1 = Config1_1
		end
	end
	if Config1 == nil then
		return Tbl
	else
		local Copy = table.clone(Tbl)
		Copy.config = Config1
		
		return Copy
	end
end

return {
	mount = function(p1, p2)
		-- upvalues: missingField (copy), AdSessionModule (copy), List (copy), withShownStringsChecked (copy), CoreGui (copy), ReactRobloxModule (copy), ReactModule (copy), FoundationModule (copy), OverlayStyleLink (copy), ProvidersModule (copy), InterstitialAdPlayerContainerModule (copy), FFlagLuaAppStudioPrerollAdSimulationModule (copy), EnvironmentModule (copy)
		local MissingFieldResult = missingField(p1.config)
		
		if MissingFieldResult then
			warn(`InterstitialAdPlayer: the ad has no valid {MissingFieldResult}, so it doesn't play`)
			p1.reportResult(AdSessionModule.Result.Failed, 0)
			p1.reportReadyToEnter()
			
			return function() end
		else
			local WithShownStringsCheckedResult = if #List > 0 then withShownStringsChecked(p1) else p1
			local InterstitialAdPlayer = Instance.new("ScreenGui")
			InterstitialAdPlayer.Name = "InterstitialAdPlayer"
			InterstitialAdPlayer.DisplayOrder = 1
			InterstitialAdPlayer.IgnoreGuiInset = true
			InterstitialAdPlayer.ResetOnSpawn = false
			InterstitialAdPlayer.ScreenInsets = Enum.ScreenInsets.DeviceSafeInsets
			InterstitialAdPlayer.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
			InterstitialAdPlayer.Parent = CoreGui
			local InterstitialAdOverlay = Instance.new("ScreenGui")
			InterstitialAdOverlay.Name = "InterstitialAdOverlay"
			InterstitialAdOverlay.DisplayOrder = 2
			InterstitialAdOverlay.IgnoreGuiInset = true
			InterstitialAdOverlay.ResetOnSpawn = false
			InterstitialAdOverlay.ScreenInsets = Enum.ScreenInsets.None
			InterstitialAdOverlay.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
			InterstitialAdOverlay.Parent = CoreGui
			local Root = ReactRobloxModule.createRoot(InterstitialAdPlayer)
			Root:render(ReactModule.createElement(FoundationModule.FoundationProvider, { overlayGui = InterstitialAdOverlay }, {
				OverlayStyleLink = ReactModule.createElement(OverlayStyleLink, { overlayGui = InterstitialAdOverlay }),
				Providers = ReactModule.createElement(ProvidersModule, nil, {
					Player = ReactModule.createElement(InterstitialAdPlayerContainerModule, {
						host = WithShownStringsCheckedResult,
						environment = if FFlagLuaAppStudioPrerollAdSimulationModule and p2 then p2 else EnvironmentModule.default()
					})
				})
			}))
			
			return function()
				-- upvalues: Root (copy), InterstitialAdPlayer (copy), InterstitialAdOverlay (copy)
				Root:unmount()
				InterstitialAdPlayer:Destroy()
				InterstitialAdOverlay:Destroy()
			end
		end
	end
}