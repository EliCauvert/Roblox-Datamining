return function(Parent, Vector)
	local Frame = Instance.new("Frame")
	Frame.Size = UDim2.fromOffset(0, 0)
	Frame.Parent = Parent
	
	return {
		overlay = Frame,
		learnViewport = function()
			-- upvalues: Frame (copy), Vector (copy)
			Frame.Size = UDim2.fromOffset(Vector.X, Vector.Y)
		end
	}
end