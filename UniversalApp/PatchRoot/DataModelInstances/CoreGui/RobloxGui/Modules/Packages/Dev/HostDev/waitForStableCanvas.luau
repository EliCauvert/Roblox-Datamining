local WaitUntilModule = require(script.Parent.waitUntil)

return function(ScrollFrame, p1, p2)
	-- upvalues: WaitUntilModule (copy)
	local Largest = math.max(p2 and p2.stableFrames or 2, 2)
	local NoP2: boolean = not p2 or p2.requireContent ~= false
	local Y = -1
	local v1 = 0
	WaitUntilModule(function(): boolean
		-- upvalues: ScrollFrame (copy), v1 (ref), Y (ref), NoP2 (copy), Largest (copy)
		local Y1 = ScrollFrame.AbsoluteCanvasSize.Y
		v1 = if Y1 == Y then v1 + 1 else 1
		Y = Y1
		local NoNoP2: boolean = not NoP2 or ScrollFrame.AbsoluteWindowSize.Y < Y1
		
		return Largest <= v1 and NoNoP2
	end, if NoP2 then "the page's canvas to grow past the window and stop growing" else "the page's canvas to stop growing", 200, p1)
end