local Parent = script:FindFirstAncestor("AppChat").Parent
local ReactModule = require(Parent.React)
local ResponsiveModule = require(Parent.Responsive)
local UseSelectorFunction = require(Parent.RoactUtils).Hooks.RoactRodux.useSelector

return {
	computeTopInset = function(p1: number, p2: number): number
		return math.max(0, p1) + math.max(0, p2)
	end,
	useTopInset = function()
		-- upvalues: UseSelectorFunction (copy), ResponsiveModule (copy), ReactModule (copy)
		local UseSelectorResult = UseSelectorFunction(function(p1)
			return if p1.GlobalGuiInset then p1.GlobalGuiInset.top else 0
		end)
		local UseDeviceInsetsResult = ResponsiveModule.useDeviceInsets()
		
		return ReactModule.useMemo(function(): number
			-- upvalues: UseSelectorResult (copy), UseDeviceInsetsResult (copy)
			return math.max(0, UseSelectorResult) + math.max(0, UseDeviceInsetsResult.top)
		end, { UseSelectorResult, UseDeviceInsetsResult.top })
	end
}