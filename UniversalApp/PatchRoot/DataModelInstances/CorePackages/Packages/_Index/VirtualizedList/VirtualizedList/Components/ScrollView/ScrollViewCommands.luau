-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local Parent = script.Parent.Parent.Parent.Parent
local _ = require(Parent.LuauPolyfill)
local _ = require(Parent.React)

return {
	default = {
		flashScrollIndicators = function(_)
			warn("flashScrollIndicators not implemented")
		end,
		scrollTo = function(p1, X, Y, p2)
			if p2 then
				p1._nativeRef.animateScrollTo(X, Y)
			else
				p1._nativeRef.current.CanvasPosition = Vector2.new(X, Y)
			end
		end,
		scrollToEnd = function(p1, p2)
			local X = if p1._nativeRef.current.ScrollingDirection == Enum.ScrollingDirection.Y then 0 else p1._nativeRef.current.AbsoluteCanvasSize.X
			local Y = if p1._nativeRef.current.ScrollingDirection == Enum.ScrollingDirection.Y then p1._nativeRef.current.AbsoluteCanvasSize.Y else 0
			
			if p2 then
				p1._nativeRef.animateScrollTo(X, Y)
			else
				p1._nativeRef.current.CanvasPosition = Vector2.new(X, Y)
			end
		end,
		zoomToRect = function(_, _, _)
			warn("zoomToRect not implemented")
		end
	}
}