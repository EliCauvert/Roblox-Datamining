-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.8ms ]]

local Parent = script:FindFirstAncestor("PYMKCarousel").Parent
local ReactModule = require(Parent.React)
local UseSelectorFunction = require(Parent.RoactUtils).Hooks.RoactRodux.useSelector
local UseNavigationFocusFunction = require(Parent.Navigation).useNavigationFocus
local FFlagEnableOnScreenAPIIntegration = require(Parent.SharedFlags).FFlagEnableOnScreenAPIIntegration
local UseIsRouteOnScreen = if FFlagEnableOnScreenAPIIntegration then require(Parent.RobloxAppNavigation).useIsRouteOnScreen else nil
local HomePagePYMKPercentageOfViewPortToStartFetch = game:DefineFastInt("HomePagePYMKPercentageOfViewPortToStartFetch", 25)

local function v5()
	-- upvalues: UseSelectorFunction (copy), ReactModule (copy)
	local UseSelectorResult = UseSelectorFunction(function(p1)
		return p1.ScreenSize
	end)
	local UseSelectorResult1 = UseSelectorFunction(function(p1)
		return p1.TopBar.topBarHeight
	end)
	local UseSelectorResult2 = UseSelectorFunction(function(p1)
		return p1.GlobalGuiInset
	end)
	
	return (ReactModule.useMemo(function()
		-- upvalues: UseSelectorResult1 (copy), UseSelectorResult (copy), UseSelectorResult2 (copy)
		return {
			min = Vector2.new(0, UseSelectorResult1),
			max = Vector2.new(UseSelectorResult.X, UseSelectorResult.Y - UseSelectorResult2.bottom)
		}
	end, {
		UseSelectorResult1,
		UseSelectorResult,
		UseSelectorResult2
	}))
end

local function v6(p1, ElementRef): boolean --[[ Line: 48 | Recovered 2 calls inlined by the compiler ]]
	-- upvalues: HomePagePYMKPercentageOfViewPortToStartFetch (copy)
	local Current = ElementRef and ElementRef.current
	
	if Current then
		local Y = Current.AbsolutePosition.Y
		local NewY = Current.AbsolutePosition.Y + Current.AbsoluteSize.Y
		local Y1 = p1.min.Y
		local Y2 = p1.max.Y
		local ScaledY = (Y2 - Y1) / 100 * HomePagePYMKPercentageOfViewPortToStartFetch
		
		return Y1 - ScaledY < Y and NewY < Y2 + ScaledY
	else
		return false
	end
end

return function(p1)
	-- upvalues: FFlagEnableOnScreenAPIIntegration (copy), UseIsRouteOnScreen (copy), UseNavigationFocusFunction (copy), v5 (copy), ReactModule (copy), HomePagePYMKPercentageOfViewPortToStartFetch (copy), v6 (copy)
	local ElementRef = p1.elementRef
	local ScrollViewPositionChangedSignal = p1.scrollViewPositionChangedSignal
	local CallbackFunction = p1.callback
	local UseIsRouteOnScreenResult = if FFlagEnableOnScreenAPIIntegration then UseIsRouteOnScreen() else UseNavigationFocusFunction()
	local v1 = v5()
	ReactModule.useEffect(function()
		-- upvalues: v1 (copy), ElementRef (copy), HomePagePYMKPercentageOfViewPortToStartFetch (upval), UseIsRouteOnScreenResult (copy), CallbackFunction (copy), ScrollViewPositionChangedSignal (copy), v6 (upval)
		local Enabled: boolean = v6(v1, ElementRef)
		if Enabled and UseIsRouteOnScreenResult then
			CallbackFunction()
		end
		if ScrollViewPositionChangedSignal then
			ScrollViewPositionChangedSignal:connect(function()
				-- upvalues: v1 (upval), ElementRef (upval), HomePagePYMKPercentageOfViewPortToStartFetch (upval), UseIsRouteOnScreenResult (upval), CallbackFunction (upval), v6 (upval)
				local Enabled: boolean = v6(v1, ElementRef)
				if Enabled and UseIsRouteOnScreenResult then
					CallbackFunction()
				end
			end)
		end
	end, {
		ElementRef,
		ScrollViewPositionChangedSignal,
		UseIsRouteOnScreenResult,
		v1
	})
end