-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local Parent = script:FindFirstAncestor("SduiSharedContent").Parent
local ReactModule = require(Parent.React)
local FoundationModule = require(Parent.Foundation)
local ViewportVisibilityImpressionsDetector = require(Parent.Impressions).ViewportVisibilityImpressionsDetector
local View = FoundationModule.View

return ReactModule.memo(function(p1)
	-- upvalues: ReactModule (copy), View (copy), ViewportVisibilityImpressionsDetector (copy)
	local UseRefResult = ReactModule.useRef(nil)
	local HasOnView = p1.onView ~= nil
	local ClampedVisibilityThreshold = math.clamp(p1.visibilityThreshold or 0.5, 0.01, 1)
	local Element = ReactModule.createElement(View, {
		tag = p1.tag or "size-full-0 auto-y",
		LayoutOrder = p1.layoutOrder,
		Visible = p1.visible,
		ref = if HasOnView then UseRefResult else nil
	}, { Content = p1.contentComponent })
	
	if HasOnView then
		return ReactModule.createElement(ReactModule.Fragment, nil, {
			Content = Element,
			Detector = ReactModule.createElement(ViewportVisibilityImpressionsDetector, {
				targetRef = UseRefResult,
				onImpression = p1.onView,
				threshold = ClampedVisibilityThreshold
			})
		})
	else
		return Element
	end
end)