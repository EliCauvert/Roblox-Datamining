local Parent = script:FindFirstAncestor("AppShell").Parent
local GetRuntimeHostFunction = require(Parent.Host.RuntimeHost).getRuntimeHost
local HostFlagsModule = require(Parent.PlatformFlags.hostFlags)
local SignalsModule = require(Parent.Signals)
local SplitPaneAnalyticsModule = require(script.Parent.SplitPaneAnalytics)
local config = { Shown = 1, Hidden = 2 }
local config1 = { toggle = 2, viewport_changed = 3 }
local _Vector2 = Vector2.new(1, 1)

local function _()
	-- upvalues: HostFlagsModule (copy)
	return HostFlagsModule().FFlagEnableSplitPaneTelemetry
end

return function(p1)
	-- upvalues: GetRuntimeHostFunction (copy), _Vector2 (copy), SplitPaneAnalyticsModule (copy), SignalsModule (copy), HostFlagsModule (copy), config (copy), config1 (copy)
	local Display = p1.display
	local UserIdFunction = GetRuntimeHostFunction().identity.userId
	
	local function _(State)
		return {
			state = State,
			isHidden = State == "inactive" or State == "collapsed"
		}
	end
	
	local _ = function(p2)
		-- upvalues: p1 (copy)
		local StateResult = p1.state(p2)
		
		return {
			state = StateResult,
			isHidden = StateResult == "inactive" or StateResult == "collapsed"
		}
	end
	
	local function readyViewport(p2)
		-- upvalues: UserIdFunction (copy), Display (copy), _Vector2 (upval)
		local UserIdResult: number = UserIdFunction(p2)
		local ViewportSize = Display.getViewportSize(p2)
		
		return if UserIdResult == nil or UserIdResult <= 0 or ViewportSize == _Vector2 or Display.getOrientation(p2) == nil then nil else Vector2.new(math.round((Display.getDesignSpaceViewportWidth(p2))), (math.round(ViewportSize.Y / Display.getPlatformScale(p2))))
	end
	
	local _ = function(Vector, p2, Action)
		-- upvalues: SplitPaneAnalyticsModule (upval)
		SplitPaneAnalyticsModule.sendSplitPaneViewChange({
			view = if p2 then 2 else 1,
			action = Action,
			viewport_width = Vector.X,
			viewport_height = Vector.Y
		})
	end
	
	local v1 = nil
	local Flag = false
	
	return {
		logChange = function(p2, Cause)
			-- upvalues: HostFlagsModule (upval), Flag (ref), UserIdFunction (copy), v1 (ref), p1 (copy), SplitPaneAnalyticsModule (upval), readyViewport (copy), config1 (upval), config (upval)
			if not HostFlagsModule().FFlagEnableSplitPaneTelemetry or not Flag or UserIdFunction(false) ~= v1 then return end
			local StateWithResult = p1.stateWith(p2.mode, p2.splitAvailable)
			local config2 = {
				state = StateWithResult,
				isHidden = StateWithResult == "inactive" or StateWithResult == "collapsed"
			}
			local StateResult = p1.state(false)
			local config3 = {
				state = StateResult,
				isHidden = StateResult == "inactive" or StateResult == "collapsed"
			}
			
			if config2.state ~= config3.state then
				SplitPaneAnalyticsModule.sendSplitPane_StateChanged({ to_state = config3.state, cause = Cause })
			end
			if config2.isHidden ~= config3.isHidden then
				local YViewport = readyViewport(false)
				
				if YViewport then
					SplitPaneAnalyticsModule.sendSplitPaneViewChange({
						view = if config3.isHidden then config.Hidden else config.Shown,
						action = config1[Cause],
						viewport_width = YViewport.X,
						viewport_height = YViewport.Y
					})
				end
			end
		end,
		logPaneControlPressed = function(Control)
			-- upvalues: HostFlagsModule (upval), SplitPaneAnalyticsModule (upval)
			if HostFlagsModule().FFlagEnableSplitPaneTelemetry then
				SplitPaneAnalyticsModule.sendSplitPane_PaneControlPressed({ control = Control })
			end
		end,
		logSupportRouteOpened = function()
			-- upvalues: HostFlagsModule (upval), SplitPaneAnalyticsModule (upval)
			if HostFlagsModule().FFlagEnableSplitPaneTelemetry then
				SplitPaneAnalyticsModule.sendSplitPane_SupportRouteOpened()
			end
		end,
		destroy = SignalsModule.createEffect(function(p2)
			-- upvalues: HostFlagsModule (upval), UserIdFunction (copy), v1 (ref), Flag (ref), readyViewport (copy), p1 (copy), SplitPaneAnalyticsModule (upval), Display (copy), config (upval)
			if not HostFlagsModule().FFlagEnableSplitPaneTelemetry then return end
			local UserIdResult = UserIdFunction(p2)
			
			if UserIdResult ~= v1 then
				v1 = UserIdResult
				Flag = false
			end
			if Flag then return end
			local YViewport = readyViewport(p2)
			local StateResult = p1.state(p2)
			local config1 = {
				state = StateResult,
				isHidden = StateResult == "inactive" or StateResult == "collapsed"
			}
			
			if YViewport ~= nil then
				Flag = true
				SplitPaneAnalyticsModule.sendAppLaunchViewport({
					viewport_width = YViewport.X,
					viewport_height = YViewport.Y,
					is_landscape = Display.getIsLandscape(p2)
				})
				SplitPaneAnalyticsModule.sendSplitPaneViewChange({
					action = 1,
					view = if config1.isHidden then config.Hidden else config.Shown,
					viewport_width = YViewport.X,
					viewport_height = YViewport.Y
				})
				SplitPaneAnalyticsModule.sendSplitPane_StateChanged({ cause = "launch", to_state = config1.state })
				
				return
			end
		end)
	}
end