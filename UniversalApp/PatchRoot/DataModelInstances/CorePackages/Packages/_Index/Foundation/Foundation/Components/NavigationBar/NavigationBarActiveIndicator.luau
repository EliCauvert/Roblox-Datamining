-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.4ms ]]

local Foundation = script:FindFirstAncestor("Foundation")
local ReactModule = require(Foundation.Parent.React)
local _ = require(script.Parent.NavigationBarTab)
local OrientationModule = require(Foundation.Enums.Orientation)
local _ = require(Foundation.Components.Types)
local ViewModule = require(Foundation.Components.View)
local UseAnimatedHighlightByOrientationModule = require(Foundation.Utility.useAnimatedHighlightByOrientation)
local UseNavigationBarVariantsModule = require(script.Parent.useNavigationBarVariants)
local UseTokensModule = require(Foundation.Providers.Style.useTokens)

return function(p1)
	-- upvalues: UseTokensModule (copy), OrientationModule (copy), UseNavigationBarVariantsModule (copy), UseAnimatedHighlightByOrientationModule (copy), ReactModule (copy), ViewModule (copy)
	local IsOrientationMatch = p1.orientation == OrientationModule.Vertical
	local Indicator = UseNavigationBarVariantsModule(UseTokensModule(), p1.orientation, not p1.isCapsule, p1.hasLabels).indicator
	local UseAnimatedHighlightByOrientationModuleResult = UseAnimatedHighlightByOrientationModule(p1.orientation, p1.activeItemId, p1.containerRef, p1.tabRefs, { p1.items, p1.hasLabels })
	
	local function toOffset(YOffset, XOffset): UDim2 --[[ Line: 40 | Recovered 2 calls inlined by the compiler ]]
		-- upvalues: IsOrientationMatch (copy)
		return if IsOrientationMatch then UDim2.fromOffset(XOffset, YOffset) else UDim2.fromOffset(YOffset, XOffset)
	end
	
	return ReactModule.createElement(ViewModule, {
		tag = Indicator.tag,
		backgroundStyle = Indicator.backgroundStyle,
		Size = ReactModule.joinBindings({
			UseAnimatedHighlightByOrientationModuleResult.size,
			UseAnimatedHighlightByOrientationModuleResult.crossSize
		}):map(function(Entry): UDim2
			-- upvalues: Indicator (copy), IsOrientationMatch (copy), toOffset (copy)
			local NewEntry = Entry[1] + 2 * Indicator.overhang
			local Thickness = Indicator.thickness or Entry[2] - 2 * Indicator.inset
			
			return toOffset(NewEntry, Thickness)
		end),
		Position = UseAnimatedHighlightByOrientationModuleResult.position:map(function(p2): UDim2
			-- upvalues: Indicator (copy), IsOrientationMatch (copy), toOffset (copy)
			local v1 = p2 - Indicator.overhang
			local Inset = Indicator.inset
			
			return toOffset(v1, Inset)
		end),
		Visible = p1.isVisible,
		ZIndex = Indicator.ZIndex,
		testId = p1.testId
	})
end