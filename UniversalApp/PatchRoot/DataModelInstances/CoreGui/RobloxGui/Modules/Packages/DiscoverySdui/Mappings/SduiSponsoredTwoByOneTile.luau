local DiscoverySdui = script:FindFirstAncestor("DiscoverySdui")
local Parent = DiscoverySdui.Parent
local GetStoreModule = require(Parent.DesignTokens.getStore)
local HostFlagsModule = require(Parent.PlatformFlags.hostFlags)
local SduiErrorsModule = require(Parent.SduiBuilder.SduiErrors)
local BuildAnalyticsContextModule = require(Parent.SduiBuilder.Analytics.buildAnalyticsContext)
local GamePlayIntentFromAnalyticsModule = require(Parent.SduiSharedContent.gamePlayIntentFromAnalytics)
local GetTwoByOneDestinationModule = require(Parent.SponsoredTile.Components.SponsoredTwoByOneTile.getTwoByOneDestination)
local SlotNodeModule = require(DiscoverySdui.Slots.slotNode)
local Frozen = table.freeze({ "hiddenStateComponent" })
local Frozen1 = table.freeze({ "overflowMenuComponent" })

local function _()
	-- upvalues: GetStoreModule (copy)
	local v1 = nil
	local _Color3 = nil
	local Transparency = nil
	
	return function(p1)
		-- upvalues: GetStoreModule (upval), v1 (ref), _Color3 (ref), Transparency (ref)
		local Tokens = GetStoreModule().getTokens(p1)
		local OverMedia0 = Tokens.Color.OverMedia.OverMedia_0
		local v2 = v1
		
		if v2 == nil or v2.padding ~= Tokens.Padding.Medium or _Color3 ~= OverMedia0.Color3 or Transparency ~= OverMedia0.Transparency then
			local config = {
				buttonSize = "Small",
				padding = Tokens.Padding.Medium,
				iconBackgroundStyle = {
					Color3 = OverMedia0.Color3,
					Transparency = OverMedia0.Transparency
				}
			}
			v1 = config
			_Color3 = OverMedia0.Color3
			Transparency = OverMedia0.Transparency
			
			return config
		else
			return v2
		end
	end
end

local function canDevicePlay(): boolean
	return false
end

local _ = function(p1)
	-- upvalues: HostFlagsModule (copy), canDevicePlay (copy)
	local SduiSponsoredTwoByOneTileName: string = `SduiSponsoredTwoByOneTile_{tostring(p1)}`
	local v1 = nil
	
	return function(p2)
		-- upvalues: p1 (copy), HostFlagsModule (upval), v1 (ref), SduiSponsoredTwoByOneTileName (copy), canDevicePlay (upval)
		local VideoPlaybackContext = p1.sduiContext(p2).videoPlaybackContext
		local FIntLuaAppGameTileVideoDwellTimeInSec = HostFlagsModule().FIntLuaAppGameTileVideoDwellTimeInSec
		local v2 = v1
		
		if v2 == nil or v2.playback ~= VideoPlaybackContext or v2.dwellSec ~= FIntLuaAppGameTileVideoDwellTimeInSec then
			local config = {
				itemIndex = nil,
				isUserIntentCandidate = false,
				analytics = nil,
				videoKey = SduiSponsoredTwoByOneTileName,
				playback = VideoPlaybackContext,
				dwellSec = FIntLuaAppGameTileVideoDwellTimeInSec,
				canDevicePlay = canDevicePlay
			}
			v1 = config
			
			return config
		else
			return v2
		end
	end
end

local _ = function(p1)
	-- upvalues: GamePlayIntentFromAnalyticsModule (copy), BuildAnalyticsContextModule (copy)
	local v1 = nil
	local v2 = nil
	local v3 = nil
	local v4 = nil
	local v5 = nil
	local v6 = nil
	local v7 = nil
	
	return function(PropsResult)
		-- upvalues: p1 (copy), v1 (ref), v2 (ref), v3 (ref), v4 (ref), v5 (ref), v6 (ref), v7 (ref), GamePlayIntentFromAnalyticsModule (upval), BuildAnalyticsContextModule (upval)
		local SduiContextResult = p1.sduiContext(false)
		local AnalyticsContext = PropsResult.analyticsContext
		local NativeAdData = PropsResult.nativeAdData
		local RootPlaceId = PropsResult.rootPlaceId or ""
		local PlaceIdOverride = PropsResult.placeIdOverride or RootPlaceId
		local LaunchDataOverride = PropsResult.launchDataOverride
		local v8 = v1
		
		if v8 == nil or v2 ~= SduiContextResult or v3 ~= AnalyticsContext or v4 ~= NativeAdData or v5 ~= PlaceIdOverride or v6 ~= RootPlaceId or v7 ~= LaunchDataOverride then
			local function v44()
				-- upvalues: GamePlayIntentFromAnalyticsModule (upval), SduiContextResult (copy), BuildAnalyticsContextModule (upval), AnalyticsContext (copy), NativeAdData (copy), PlaceIdOverride (copy), RootPlaceId (copy), LaunchDataOverride (copy)
				return GamePlayIntentFromAnalyticsModule(SduiContextResult, BuildAnalyticsContextModule(AnalyticsContext, { nativeAdData = NativeAdData }), {
					placeId = PlaceIdOverride,
					rootPlaceId = RootPlaceId,
					launchData = LaunchDataOverride
				})
			end
			
			v1 = v44
			v2 = SduiContextResult
			v3 = AnalyticsContext
			v4 = NativeAdData
			v5 = PlaceIdOverride
			v6 = RootPlaceId
			v7 = LaunchDataOverride
			
			return v44
		else
			return v8
		end
	end
end

local _ = function()
	-- upvalues: GetTwoByOneDestinationModule (copy), SduiErrorsModule (copy)
	local v1 = nil
	
	return function(p1, PropsResult)
		-- upvalues: v1 (ref), GetTwoByOneDestinationModule (upval), SduiErrorsModule (upval)
		local UniverseId = if PropsResult.universeId == "0" then "" else PropsResult.universeId or ""
		local Text: string = `{PropsResult.contentType}|{PropsResult.clickoutUrl}|{UniverseId}`
		
		if v1 == Text then return end
		v1 = Text
		
		if not GetTwoByOneDestinationModule(PropsResult.contentType, PropsResult.clickoutUrl, UniverseId, PropsResult.ctaText).isValid then
			local SduiContextResult = p1.sduiContext(false)
			SduiContextResult.dependencies.logger.reportError(SduiErrorsModule.SduiErrorType.InvalidProps, {
				componentType = "SponsoredTwoByOneTile",
				propName = "contentType",
				message = `Missing destination for 2x1, contentType: {PropsResult.contentType}, clickoutUrl: {PropsResult.clickoutUrl}, universeId: {PropsResult.universeId}`
			}, SduiContextResult.appPage)
			
			return
		end
	end
end

local function slotNodes(p1, ExtraLocalProps, p2, p3, Callback)
	-- upvalues: SlotNodeModule (copy), Frozen (copy), GetStoreModule (copy), Frozen1 (copy)
	local v2 = nil
	local SlotNodeModuleResult = SlotNodeModule(p2, p3, Frozen, function(p4): boolean
		-- upvalues: p3 (copy)
		return p3.props(p4).hiddenStateComponent ~= nil
	end, function(p4)
		-- upvalues: Callback (copy), p1 (copy), p3 (copy), v2 (ref), ExtraLocalProps (copy)
		local CallbackResult = Callback(p4)
		local HiddenStateComponent = p1.configs(p3, p4).hiddenStateComponent
		
		if CallbackResult == nil or HiddenStateComponent == nil or not CallbackResult.isHidden(p4) then
			return nil
		end
		local SduiContextResult = p3.sduiContext(p4)
		local v3 = v2
		
		if v3 == nil or v3.config ~= HiddenStateComponent or v3.sduiContext ~= SduiContextResult then
			local config = {
				debugName = "SduiSponsoredTwoByOneTile.HiddenState",
				config = HiddenStateComponent,
				sduiContext = SduiContextResult,
				extraLocalProps = ExtraLocalProps
			}
			v2 = config
			
			return config
		else
			return v3
		end
	end)
	local v3 = nil
	local _Color3 = nil
	local Transparency = nil
	
	local function v54(p4)
		-- upvalues: GetStoreModule (upval), v3 (ref), _Color3 (ref), Transparency (ref)
		local Tokens = GetStoreModule().getTokens(p4)
		local OverMedia0 = Tokens.Color.OverMedia.OverMedia_0
		local v4 = v3
		
		if v4 == nil or v4.padding ~= Tokens.Padding.Medium or _Color3 ~= OverMedia0.Color3 or Transparency ~= OverMedia0.Transparency then
			local config = {
				buttonSize = "Small",
				padding = Tokens.Padding.Medium,
				iconBackgroundStyle = {
					Color3 = OverMedia0.Color3,
					Transparency = OverMedia0.Transparency
				}
			}
			v3 = config
			_Color3 = OverMedia0.Color3
			Transparency = OverMedia0.Transparency
			
			return config
		else
			return v4
		end
	end
	
	local v4 = nil
	local v5 = nil
	local v6 = nil
	
	return {
		hiddenStateComponent = SlotNodeModuleResult,
		overflowMenuComponent = SlotNodeModule(p2, p3, Frozen1, function(p4): boolean
			-- upvalues: p3 (copy)
			return p3.props(p4).overflowMenuComponent ~= nil
		end, function(p4)
			-- upvalues: Callback (copy), p1 (copy), p3 (copy), v54 (copy), v4 (ref), v5 (ref), v6 (ref)
			local CallbackResult = Callback(p4)
			local OverflowMenuResult = if CallbackResult then CallbackResult.overflowMenu(p4) else nil
			local OverflowMenuComponent = p1.configs(p3, p4).overflowMenuComponent
			
			if OverflowMenuResult == nil or OverflowMenuComponent == nil then
				return nil
			end
			local v7 = v54(p4)
			local SduiContextResult = p3.sduiContext(p4)
			local v8 = v4
			
			if v8 == nil or v8.config ~= OverflowMenuComponent or v8.sduiContext ~= SduiContextResult or v5 ~= v7 or v6 ~= OverflowMenuResult then
				local config = {
					debugName = "SduiSponsoredTwoByOneTile.OverflowMenu",
					config = OverflowMenuComponent,
					sduiContext = SduiContextResult,
					extraLocalProps = {
						includeMenuItemTelemetry = true,
						zIndex = 5,
						anchorPoint = Vector2.new(1, 0),
						buttonIconBackgroundStyle = v7.iconBackgroundStyle,
						buttonSize = v7.buttonSize,
						hasOverflowButton = OverflowMenuResult.hasOverflowButton,
						menu = OverflowMenuResult.menu,
						position = UDim2.new(1, -v7.padding, 0, v7.padding),
						shouldShowAnchor = OverflowMenuResult.shouldShowAnchor
					}
				}
				v4 = config
				v5 = v7
				v6 = OverflowMenuResult
				
				return config
			else
				return v8
			end
		end)
	}
end

return table.freeze({
	create = function(p1, p2)
		-- upvalues: GetTwoByOneDestinationModule (copy), SduiErrorsModule (copy), GamePlayIntentFromAnalyticsModule (copy), BuildAnalyticsContextModule (copy), HostFlagsModule (copy), canDevicePlay (copy), slotNodes (copy)
		local v2 = nil
		
		local function v71(p3, PropsResult)
			-- upvalues: v2 (ref), GetTwoByOneDestinationModule (upval), SduiErrorsModule (upval)
			local UniverseId = if PropsResult.universeId == "0" then "" else PropsResult.universeId or ""
			local Text: string = `{PropsResult.contentType}|{PropsResult.clickoutUrl}|{UniverseId}`
			
			if v2 == Text then return end
			v2 = Text
			
			if not GetTwoByOneDestinationModule(PropsResult.contentType, PropsResult.clickoutUrl, UniverseId, PropsResult.ctaText).isValid then
				local SduiContextResult = p3.sduiContext(false)
				SduiContextResult.dependencies.logger.reportError(SduiErrorsModule.SduiErrorType.InvalidProps, {
					componentType = "SponsoredTwoByOneTile",
					propName = "contentType",
					message = `Missing destination for 2x1, contentType: {PropsResult.contentType}, clickoutUrl: {PropsResult.clickoutUrl}, universeId: {PropsResult.universeId}`
				}, SduiContextResult.appPage)
				
				return
			end
		end
		
		local v3 = nil
		local v4 = nil
		local AnalyticsContext = nil
		local NativeAdData = nil
		local PlaceIdOverride = nil
		local RootPlaceId = nil
		local LaunchDataOverride = nil
		
		local function v79(PropsResult)
			-- upvalues: p1 (copy), v3 (ref), v4 (ref), AnalyticsContext (ref), NativeAdData (ref), PlaceIdOverride (ref), RootPlaceId (ref), LaunchDataOverride (ref), GamePlayIntentFromAnalyticsModule (upval), BuildAnalyticsContextModule (upval)
			local SduiContextResult = p1.sduiContext(false)
			local AnalyticsContext = PropsResult.analyticsContext
			local NativeAdData = PropsResult.nativeAdData
			local RootPlaceId = PropsResult.rootPlaceId or ""
			local PlaceIdOverride = PropsResult.placeIdOverride or RootPlaceId
			local LaunchDataOverride = PropsResult.launchDataOverride
			local v5 = v3
			
			if v5 == nil or v4 ~= SduiContextResult or AnalyticsContext ~= AnalyticsContext or NativeAdData ~= NativeAdData or PlaceIdOverride ~= PlaceIdOverride or RootPlaceId ~= RootPlaceId or LaunchDataOverride ~= LaunchDataOverride then
				local function v44()
					-- upvalues: GamePlayIntentFromAnalyticsModule (upval), SduiContextResult (copy), BuildAnalyticsContextModule (upval), AnalyticsContext (copy), NativeAdData (copy), PlaceIdOverride (copy), RootPlaceId (copy), LaunchDataOverride (copy)
					return GamePlayIntentFromAnalyticsModule(SduiContextResult, BuildAnalyticsContextModule(AnalyticsContext, { nativeAdData = NativeAdData }), {
						placeId = PlaceIdOverride,
						rootPlaceId = RootPlaceId,
						launchData = LaunchDataOverride
					})
				end
				
				v3 = v44
				v4 = SduiContextResult
				AnalyticsContext = AnalyticsContext
				NativeAdData = NativeAdData
				PlaceIdOverride = PlaceIdOverride
				RootPlaceId = RootPlaceId
				LaunchDataOverride = LaunchDataOverride
				
				return v44
			else
				return v5
			end
		end
		
		local SduiSponsoredTwoByOneTileName: string = `SduiSponsoredTwoByOneTile_{tostring(p1)}`
		local v5 = nil
		
		local function v82(p4)
			-- upvalues: p1 (copy), HostFlagsModule (upval), v5 (ref), SduiSponsoredTwoByOneTileName (copy), canDevicePlay (upval)
			local VideoPlaybackContext = p1.sduiContext(p4).videoPlaybackContext
			local FIntLuaAppGameTileVideoDwellTimeInSec = HostFlagsModule().FIntLuaAppGameTileVideoDwellTimeInSec
			local v6 = v5
			
			if v6 == nil or v6.playback ~= VideoPlaybackContext or v6.dwellSec ~= FIntLuaAppGameTileVideoDwellTimeInSec then
				local config = {
					itemIndex = nil,
					isUserIntentCandidate = false,
					analytics = nil,
					videoKey = SduiSponsoredTwoByOneTileName,
					playback = VideoPlaybackContext,
					dwellSec = FIntLuaAppGameTileVideoDwellTimeInSec,
					canDevicePlay = canDevicePlay
				}
				v5 = config
				
				return config
			else
				return v6
			end
		end
		
		local ParentRef = { current = nil }
		local config = { parentRef = ParentRef }
		
		local function onGuiObjectChanged(Current)
			-- upvalues: ParentRef (copy)
			ParentRef.current = Current
		end
		
		return {
			inputs = function(p4, p5)
				-- upvalues: p2 (copy), v71 (copy), v79 (copy), v82 (copy), onGuiObjectChanged (copy)
				local InputsResult = p2.inputs(p4, p5)
				
				if InputsResult == nil then
					return nil
				else
					local PropsResult = p4.props(p5)
					local ConfigsResult = p2.configs(p4, p5)
					local SduiContextResult = p4.sduiContext(p5)
					v71(p4, PropsResult)
					InputsResult.triggerFeedback = SduiContextResult.dependencies.triggerFeedback
					InputsResult.hasOverflowMenu = ConfigsResult.overflowMenuComponent ~= nil
					InputsResult.hasHiddenState = ConfigsResult.hiddenStateComponent ~= nil
					InputsResult.gamePlayIntent = v79(PropsResult)
					InputsResult.video = v82(p5)
					InputsResult.onGuiObjectChanged = onGuiObjectChanged
					
					return InputsResult
				end
			end,
			slotNodes = function(p4, p5, p6)
				-- upvalues: slotNodes (upval), p2 (copy), config (copy)
				return (slotNodes(p2, config, p4, p5, p6))
			end
		}
	end
})