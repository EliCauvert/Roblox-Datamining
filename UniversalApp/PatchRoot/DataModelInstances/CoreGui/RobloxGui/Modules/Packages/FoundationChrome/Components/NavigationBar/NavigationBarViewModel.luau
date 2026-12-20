local Components = script:FindFirstAncestor("Components")
local Parent = Components.Parent.Parent
local GetRuntimeHostFunction = require(Parent.Host.RuntimeHost).getRuntimeHost
local SignalsModule = require(Parent.Signals)
local BoundModule = require(Components.Parent.bound)
local CreateFoundationChromeMetricsModule = require(Components.Parent.createFoundationChromeMetrics)
local CreateNavigationItemsModule = require(Parent.AppChrome.createNavigationItems)

return function(p1)
	-- upvalues: CreateNavigationItemsModule (copy), GetRuntimeHostFunction (copy), CreateFoundationChromeMetricsModule (copy), SignalsModule (copy), BoundModule (copy)
	local PeekInputsResult = p1.peekInputs()
	local Chrome = PeekInputsResult.chrome
	local ScrollAway = PeekInputsResult.scrollAway
	local NavigationItemsModule = CreateNavigationItemsModule({
		whileAttached = p1.whileAttached,
		chrome = Chrome,
		shell = PeekInputsResult.shell,
		focusFrames = PeekInputsResult.focusFrames
	})
	local FoundationChromeMetricsModule = CreateFoundationChromeMetricsModule((GetRuntimeHostFunction().getDisplayStore()))
	local GetFooterRatio = if ScrollAway then ScrollAway.getFooterRatio else function(p2): number
		-- upvalues: Chrome (copy)
		return if Chrome.isNavBarVisible(p2) then 1 else 0
	end
	local Computed = SignalsModule.createComputed(function(p2)
		-- upvalues: Chrome (copy)
		local BackgroundFillsResult = Chrome.backgroundFills(p2)
		
		return {
			bar = BackgroundFillsResult.navigationBar,
			surface = BackgroundFillsResult.surface
		}
	end)
	local Computed1 = SignalsModule.createComputed(function(p2): boolean
		-- upvalues: Chrome (copy)
		return not Chrome.isFloatingBar(p2)
	end)
	
	local function barHeight(p2)
		-- upvalues: FoundationChromeMetricsModule (copy), Computed1 (copy)
		return FoundationChromeMetricsModule.navigationBarHeight(not Computed1(p2), p2)
	end
	
	local function _(p2)
		-- upvalues: Computed1 (copy), GetFooterRatio (copy)
		return if Computed1(p2) then GetFooterRatio(p2) else 0
	end
	
	local Computed2 = SignalsModule.createComputed(function(p2): number
		-- upvalues: Computed1 (copy), GetFooterRatio (copy)
		return if Computed1(p2) and GetFooterRatio(p2) > 0 then 2 else 0
	end)
	
	return {
		items = NavigationItemsModule.items,
		activeItemId = NavigationItemsModule.activeItemId,
		isDocked = Computed1,
		visibilityChange = NavigationItemsModule.visibilityChange,
		barPosition = BoundModule((SignalsModule.createComputed(function(p2): UDim2
			-- upvalues: FoundationChromeMetricsModule (copy), Computed1 (copy), Chrome (copy), GetFooterRatio (copy)
			local NavigationBarHeightResult = FoundationChromeMetricsModule.navigationBarHeight(not Computed1(p2), p2)
			
			return UDim2.new(0, 0, 1, -NavigationBarHeightResult + (1 - GetFooterRatio(p2)) * (NavigationBarHeightResult + Chrome.systemBarInsets(p2).bottom))
		end))),
		barSize = BoundModule((SignalsModule.createComputed(function(p2): UDim2
			-- upvalues: barHeight (copy)
			return UDim2.new(1, 0, 0, barHeight(p2))
		end))),
		insetVisible = BoundModule((SignalsModule.createComputed(function(p2): boolean
			-- upvalues: Chrome (copy)
			return Chrome.systemBarInsets(p2).bottom > 0
		end))),
		insetPosition = BoundModule((SignalsModule.createComputed(function(p2): UDim2
			-- upvalues: Computed2 (copy)
			return UDim2.new(0, 0, 1, -Computed2(p2))
		end))),
		insetSize = BoundModule((SignalsModule.createComputed(function(p2): UDim2
			-- upvalues: Chrome (copy), Computed2 (copy)
			return UDim2.new(1, 0, 0, Chrome.systemBarInsets(p2).bottom + Computed2(p2))
		end))),
		insetColor = BoundModule((SignalsModule.createComputed(function(p2)
			-- upvalues: Computed (copy), Computed1 (copy), GetFooterRatio (copy)
			local ComputedResult = Computed(p2)
			
			return ComputedResult.bar.Color3:Lerp(ComputedResult.surface.Color3, 1 - (if Computed1(p2) then GetFooterRatio(p2) else 0))
		end))),
		insetTransparency = BoundModule((SignalsModule.createComputed(function(p2)
			-- upvalues: Computed (copy), Chrome (copy), Computed1 (copy), GetFooterRatio (copy)
			local ComputedResult = Computed(p2)
			local Transparency = ComputedResult.bar.Transparency
			
			return Transparency + ((if Chrome.isContentUnderInsets(p2) then 1 else ComputedResult.surface.Transparency) - Transparency) * (1 - (if Computed1(p2) then GetFooterRatio(p2) else 0))
		end))),
		background = SignalsModule.createComputed(function(p2)
			-- upvalues: Computed (copy), Computed1 (copy)
			local Bar = Computed(p2).bar
			
			return if Computed1(p2) then Bar else { Transparency = 1, Color3 = Bar.Color3 }
		end),
		onActivated = NavigationItemsModule.onActivated,
		onFrameRef = NavigationItemsModule.onFrameRef,
		onSelectionDrawn = NavigationItemsModule.onSelectionDrawn,
		onVisibilityDrawn = NavigationItemsModule.onVisibilityDrawn
	}
end