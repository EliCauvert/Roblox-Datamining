local LayoutSamplerModule = require(script.Parent.layoutSampler)

return function(Parent, FontFace, Text, TextSize, X)
	-- upvalues: LayoutSamplerModule (copy)
	local Frame = Instance.new("Frame")
	Frame.BackgroundTransparency = 1
	Frame.Size = UDim2.fromOffset(600, 600)
	Frame.Parent = Parent
	local RunLayoutFramesResult = LayoutSamplerModule.runLayoutFrames(Frame, {
		step = function()
			-- upvalues: X (copy), TextSize (copy), FontFace (copy), Text (copy), Frame (copy)
			local Label = Instance.new("TextLabel")
			Label.Name = "Label"
			Label.BackgroundTransparency = 1
			Label.Size = UDim2.new()
			Label.AutomaticSize = Enum.AutomaticSize.XY
			Label.TextWrapped = X ~= nil
			Label.TextSize = TextSize
			Label.FontFace = FontFace
			Label.Text = Text
			Label.Parent = Frame
			
			if X ~= nil then
				local SizeConstraint = Instance.new("UISizeConstraint")
				SizeConstraint.MaxSize = Vector2.new(X, 1e999)
				SizeConstraint.Parent = Label
			end
		end
	})
	Frame:Destroy()
	local Label = RunLayoutFramesResult.settled.byPath["/Label"]
	assert(Label ~= nil, "the label is not in the settled frame")
	
	return Label.rect.width
end