local Components = script:FindFirstAncestor("Components")
local Parent = Components.Parent.Parent
local HostFlagsModule = require(Parent.PlatformFlags.hostFlags)
local CreateGameImpressionsSenderModule = require(Components.Parent.createGameImpressionsSender)
local CreateCollectionImpressionSenderModule = require(Parent.ServerConfiguredEvents.Collections.createCollectionImpressionSender)
local SduiCollectionCarouselImpressionSurfaceModule = require(Components.SduiCollectionCarousel.Generated.SduiCollectionCarouselImpressionSurface)
local AttachComponentImpressionsModule = require(Parent.PageRuntime.attachComponentImpressions)

return function(p1, p2)
	-- upvalues: HostFlagsModule (copy), AttachComponentImpressionsModule (copy), SduiCollectionCarouselImpressionSurfaceModule (copy), CreateCollectionImpressionSenderModule (copy), CreateGameImpressionsSenderModule (copy)
	local function _(p3)
		-- upvalues: p1 (copy)
		return p1.inputs(p3).shouldUseFrameBoundsForImpressions
	end
	
	local _ = function(p3)
		-- upvalues: p1 (copy)
		return p1.inputs(p3).respectClipAncestors
	end
	
	local Analytics = p2.analytics
	
	return AttachComponentImpressionsModule(p1, SduiCollectionCarouselImpressionSurfaceModule, {
		visibilityObserver = "none",
		impressionsTag = Analytics.impressionsTag,
		isTracking = function(): boolean
			return true
		end,
		area = function(p3): string
			-- upvalues: HostFlagsModule (upval), p1 (copy)
			local IsShouldUseFrameBoundsForImpressions: boolean = if HostFlagsModule().FFlagLuaAppUseFrameBoundsImpressions then true else p1.inputs(p3).shouldUseFrameBoundsForImpressions == true
			
			return if IsShouldUseFrameBoundsForImpressions then if p1.inputs(p3).respectClipAncestors then "frameClipped" else "frame" else "screen"
		end,
		container = p2.scroller,
		scroller = p2.scroller,
		requests = p2.requests.pulse,
		send = CreateCollectionImpressionSenderModule({
			componentType = "CollectionCarousel",
			sduiContext = function(p3)
				-- upvalues: p1 (copy)
				return p1.inputs(p3).sduiContext
			end,
			itemConfigs = p2.itemConfigs,
			analytics = Analytics,
			startRow = function(p3)
				-- upvalues: p1 (copy)
				return p1.inputs(p3).startRow
			end,
			impressionEventName = function(p3)
				-- upvalues: p1 (copy)
				return p1.inputs(p3).impressionEventName
			end,
			skipItemImpressionsLog = function(p3)
				-- upvalues: p1 (copy)
				return p1.inputs(p3).skipItemImpressionsLog
			end,
			sendGameImpressions = CreateGameImpressionsSenderModule(nil, nil)
		})
	})
end