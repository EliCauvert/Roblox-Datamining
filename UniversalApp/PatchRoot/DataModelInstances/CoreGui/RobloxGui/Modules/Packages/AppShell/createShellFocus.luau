local Parent = script:FindFirstAncestor("AppShell").Parent
local SignalsModule = require(Parent.Signals)
local FocusRulesModule = require(Parent.AppShell.FocusRules)

return function(p1)
	-- upvalues: FocusRulesModule (copy), SignalsModule (copy)
	local Layout = p1.layout
	local Shell = Layout.shell
	local FocusFrames = Layout.focusFrames
	local config = {
		restoreKey = nil,
		restoreTarget = nil,
		shellScope = nil,
		openTethered = nil,
		notificationRoot = nil,
		layout = Layout,
		shell = Shell,
		frames = FocusFrames,
		manager = p1.manager,
		inputStore = p1.inputStore,
		navigationBarShown = p1.navigationBarShown,
		bumpers = p1.bumpers,
		remembered = {},
		defaultTargets = function(_, _, _)
			return {}
		end,
		targets = function(_)
			return {}
		end,
		back = function(): boolean
			return false
		end,
		syncScopes = function(_, _): boolean
			return false
		end,
		openTransients = {},
		syncTransients = function(_) end,
		drawerScope = function(_)
			return nil
		end,
		openApp = {}
	}
	Shell.setFocusBack(p1.manager.back)
	local List = {
		function()
			-- upvalues: Shell (copy)
			Shell.setFocusBack(nil)
		end
	}
	
	for _, value in FocusRulesModule do
		table.insert(List, value.module.start(config))
	end
	local PreviousRoute = nil
	local CurrentRoute = nil
	local Effect = SignalsModule.createEffect(function(p2)
		-- upvalues: Shell (copy), CurrentRoute (ref), PreviousRoute (ref)
		local CurrentRouteResult = Shell.navigation.currentRoute(p2)
		
		if CurrentRouteResult ~= CurrentRoute then
			PreviousRoute = CurrentRoute
			CurrentRoute = CurrentRouteResult
		end
	end)
	
	return {
		openSurfaces = function()
			-- upvalues: FocusFrames (copy), Shell (copy), config (copy), PreviousRoute (ref), CurrentRoute (ref)
			local EntriesResult = FocusFrames.entries(false)
			local v1 = nil
			local Dialog = nil
			
			for _, value in Shell.appLayer(false) do
				for _, value1 in config.openApp do
					if value1.key == value.entry.key then
						if value.request.element == "dialog" then
							Dialog = { frame = value1.frame, route = value.entry.name }
						else
							v1 = value1
						end
					end
				end
			end
			local V13 = v1 or config.openTransients[#config.openTransients]
			
			return {
				tethered = if config.openTethered then config.openTethered.frame else nil,
				transient = if V13 then V13.frame else config.notificationRoot,
				dialog = Dialog,
				page = EntriesResult[Shell.active(false).regions.content.key],
				navigationBar = FocusFrames.navigationBar(false),
				previousRoute = PreviousRoute,
				currentRoute = CurrentRoute
			}
		end,
		destroy = function()
			-- upvalues: Effect (copy), List (copy)
			Effect()
			
			for i = #List, 1, -1 do
				List[i]()
			end
			table.clear(List)
		end
	}
end