local WholePixelsModule = require(script:FindFirstAncestor("AppChromeContributions").Parent.LayoutCore.wholePixels)

local function _(p1, p2)
	-- upvalues: WholePixelsModule (copy)
	return WholePixelsModule(p1 * p2.Config.UI.Scale)
end

return {
	formsOf = function(p1, p2, Callback)
		-- upvalues: WholePixelsModule (copy)
		return if p1 == "search" then {
			{
				name = "inline",
				slot = "center",
				min = WholePixelsModule(p2.Config.UI.Scale * 400),
				max = WholePixelsModule(p2.Config.UI.Scale * 400)
			},
			{
				name = "icon",
				slot = "trailing",
				rank = 10,
				min = Callback("icon")
			}
		} else nil
	end
}