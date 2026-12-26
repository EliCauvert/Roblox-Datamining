-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.2ms ]]

local Parent = script:FindFirstAncestor("SduiSharedContent").Parent
local ReactModule = require(Parent.React)
local FoundationModule = require(Parent.Foundation)
local ViewportVisibilityImpressionsDetector = require(Parent.Impressions).ViewportVisibilityImpressionsDetector
local SystemBanner = FoundationModule.SystemBanner

return ReactModule.memo(function(p1)
	-- upvalues: ReactModule (copy), SystemBanner (copy), ViewportVisibilityImpressionsDetector (copy)
	local UseRefResult = ReactModule.useRef(nil)
	local HasOnView = p1.onView ~= nil
	local Element = ReactModule.createElement(SystemBanner, {
		severity = p1.severity,
		variant = p1.variant,
		title = p1.title,
		description = p1.description,
		actions = p1.actions,
		onClose = p1.onClose,
		AnchorPoint = p1.anchorPoint,
		LayoutOrder = p1.layoutOrder,
		Position = p1.position,
		Visible = p1.visible,
		ZIndex = p1.zIndex,
		testId = p1.testId,
		ref = if HasOnView then UseRefResult else nil
	})
	
	if HasOnView then
		return ReactModule.createElement(ReactModule.Fragment, nil, {
			Banner = Element,
			OnViewDetector = ReactModule.createElement(ViewportVisibilityImpressionsDetector, { targetRef = UseRefResult, onImpression = p1.onView })
		})
	else
		return Element
	end
end)