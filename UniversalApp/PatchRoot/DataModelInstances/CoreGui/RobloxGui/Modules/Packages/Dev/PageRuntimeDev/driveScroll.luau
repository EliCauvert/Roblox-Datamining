local _ = script:FindFirstAncestor("PageRuntimeDev").Parent.Parent

local function _(p1)
	return p1
end

return table.freeze({
	scrollTo = function(p1, Y)
		p1.setCanvasPositionFromScrollingFrame({ CanvasPosition = Vector2.new(0, Y) })
	end,
	setViewport = function(p1, Y)
		p1.setExtentsFromScrollingFrame({
			AbsoluteWindowSize = Vector2.new(0, Y),
			AbsoluteCanvasSize = Vector2.new(0, p1.getContentHeight(false))
		})
	end
})