local Components = script:FindFirstAncestor("Components")
local Parent = Components.Parent.Parent
local GetInputStoreModule = require(Parent.Adaptivity.Input.getInputStore)
local GetCompositionLayoutModule = require(Parent.AppComposition.getCompositionLayout)
local SignalsModule = require(Parent.Signals)
local TypedTutilsModule = require(Parent.TypedTutils.TypedTutils)
local BoundModule = require(Components.Parent.bound)
local CreateNavigationItemsModule = require(Parent.AppChrome.createNavigationItems)
local config = { left = "PsL1", right = "PsR1" }
local config1 = { left = "XboxLb", right = "XboxRb" }

return function(p1)
	-- upvalues: CreateNavigationItemsModule (copy), GetInputStoreModule (copy), config (copy), config1 (copy), GetCompositionLayoutModule (copy), SignalsModule (copy), TypedTutilsModule (copy), BoundModule (copy)
	local PeekInputsResult = p1.peekInputs()
	local Chrome = PeekInputsResult.chrome
	local Bumpers = PeekInputsResult.bumpers
	local NavigationItemsModule = CreateNavigationItemsModule({
		whileAttached = p1.whileAttached,
		chrome = Chrome,
		shell = PeekInputsResult.shell,
		focusFrames = PeekInputsResult.focusFrames
	})
	local InputStoreModule = GetInputStoreModule()
	local Config = if InputStoreModule.getGamepadGlyphs() == "PlayStation" then config else config1
	local GetBreakpointYFunction = GetCompositionLayoutModule().getBreakpointY
	
	return {
		items = NavigationItemsModule.items,
		activeItemId = NavigationItemsModule.activeItemId,
		visibilityChange = NavigationItemsModule.visibilityChange,
		navigation = Chrome.navigationContributions,
		hasBumpers = function(): boolean
			-- upvalues: Bumpers (copy)
			return Bumpers ~= nil
		end,
		glyphs = function()
			-- upvalues: Config (copy)
			return Config
		end,
		isContained = Chrome.isContained,
		containedLayout = SignalsModule.createComputed(function(p2)
			-- upvalues: Chrome (copy)
			local SharedInsetsResult = Chrome.sharedInsets(p2)
			
			return {
				buttonsPosition = UDim2.fromOffset(SharedInsetsResult.panel, SharedInsetsResult.panel),
				buttonsSize = UDim2.fromOffset(SharedInsetsResult.left - 2 * SharedInsetsResult.panel, (math.max(0, SharedInsetsResult.navTop - 2 * SharedInsetsResult.panel))),
				navPosition = UDim2.fromOffset(SharedInsetsResult.panel, SharedInsetsResult.navTop),
				gap = UDim.new(0, SharedInsetsResult.panel)
			}
		end, TypedTutilsModule.shallowEqual),
		visible = BoundModule(Chrome.isNavBarVisible),
		hintsShown = BoundModule((SignalsModule.createComputed(function(p2): boolean
			-- upvalues: Bumpers (copy), GetBreakpointYFunction (copy)
			if Bumpers == nil or not Bumpers.isEnabled(p2) then
				return false
			else
				local BreakpointY = GetBreakpointYFunction(p2)
				
				return BreakpointY ~= "XSmall" and BreakpointY ~= "Small"
			end
		end))),
		directional = BoundModule(InputStoreModule.getIsDirectional),
		topInsetVisible = BoundModule((SignalsModule.createComputed(function(p2): boolean
			-- upvalues: Chrome (copy)
			return Chrome.deviceInsets(p2).top > 0 and not Chrome.isContained(p2)
		end))),
		topInsetPosition = BoundModule((SignalsModule.createComputed(function(p2): UDim2
			-- upvalues: Chrome (copy)
			return UDim2.fromOffset(0, -Chrome.deviceInsets(p2).top)
		end))),
		topInsetSize = BoundModule((SignalsModule.createComputed(function(p2): UDim2
			-- upvalues: Chrome (copy)
			return UDim2.fromOffset(Chrome.sharedInsets(p2).left, Chrome.deviceInsets(p2).top)
		end))),
		railPosition = BoundModule((SignalsModule.createComputed(function(p2): UDim2
			-- upvalues: Chrome (copy)
			return UDim2.fromOffset(0, if Chrome.isContained(p2) then 0 else Chrome.sharedInsets(p2).screenTop)
		end))),
		railSize = BoundModule((SignalsModule.createComputed(function(p2): UDim2
			-- upvalues: Chrome (copy)
			local SharedInsetsResult = Chrome.sharedInsets(p2)
			
			return UDim2.new(0, SharedInsetsResult.left, 1, if Chrome.isContained(p2) then 0 else -SharedInsetsResult.screenTop)
		end))),
		background = SignalsModule.createComputed(function(p2)
			-- upvalues: Chrome (copy)
			return Chrome.backgroundFills(p2).navigationBar
		end),
		isExpanded = Chrome.isRailExpanded,
		onActivated = NavigationItemsModule.onActivated,
		onFrameRef = NavigationItemsModule.onFrameRef,
		onSelectionDrawn = NavigationItemsModule.onSelectionDrawn,
		onVisibilityDrawn = NavigationItemsModule.onVisibilityDrawn
	}
end