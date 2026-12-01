local ResponsiveModule = require(script.Parent.Parent.Parent.Responsive)

return function(Touch, Vector): boolean
	-- upvalues: ResponsiveModule (copy)
	if Touch == ResponsiveModule.Input.Touch then
		local Smallest = math.min(Vector.X, Vector.Y)
		
		return Smallest > 0 and Smallest < 600
	else
		return false
	end
end