local function label(Frame, Text, Size, Position, TextSize)
	local Label = Instance.new("TextLabel")
	Label.BackgroundTransparency = 1
	Label.Size = Size
	Label.Position = Position
	Label.Text = Text
	Label.TextSize = TextSize
	Label.TextColor3 = Color3.new(1, 1, 1)
	Label.TextXAlignment = Enum.TextXAlignment.Left
	Label.TextYAlignment = Enum.TextYAlignment.Top
	Label.TextWrapped = true
	Label.Font = Enum.Font.Code
	Label.Parent = Frame
	
	return Label
end

local function describe(p1): string
	local List = { `{p1.time} {p1.method} {p1.path}` }
	table.insert(List, `status {p1.status or "pending"}, {#p1.templateIds} templates{if p1.frames then `, {p1.frames} frames (streamed)` else ""}`)
	
	if p1.refused then
		table.insert(List, `REFUSED: {p1.refused}`)
	elseif #p1.webTemplateIds > 0 then
		table.insert(List, `WARNING: -web templates: {table.concat(p1.webTemplateIds, ", ")}`)
	end
	return table.concat(List, "\n")
end

return function(p2, Parent)
	-- upvalues: label (copy), describe (copy)
	local SduiCapturePanel = Instance.new("ScreenGui")
	SduiCapturePanel.Name = "SduiCapturePanel"
	SduiCapturePanel.ResetOnSpawn = false
	SduiCapturePanel.DisplayOrder = 1000
	SduiCapturePanel.Parent = Parent
	local Frame = Instance.new("Frame")
	Frame.Size = UDim2.fromOffset(480, 330)
	Frame.Position = UDim2.new(1, -488, 0, 8)
	Frame.BackgroundColor3 = Color3.fromRGB(24, 24, 28)
	Frame.BackgroundTransparency = 0.05
	Frame.BorderSizePixel = 0
	Frame.Parent = SduiCapturePanel
	label(Frame, "SDUI capture (dev)  file name:", UDim2.fromOffset(240, 20), UDim2.fromOffset(8, 6), 14)
	local TextBox = Instance.new("TextBox")
	TextBox.Size = UDim2.fromOffset(220, 22)
	TextBox.Position = UDim2.fromOffset(250, 4)
	TextBox.Text = "response.json"
	TextBox.ClearTextOnFocus = false
	TextBox.TextSize = 14
	TextBox.Font = Enum.Font.Code
	TextBox.TextColor3 = Color3.new(0, 0, 0)
	TextBox.BackgroundColor3 = Color3.new(1, 1, 1)
	TextBox.BackgroundTransparency = 0
	TextBox.Parent = Frame
	local CaptureSinkSh = label(Frame, "Open a page, then Save a row. Sink: dev/capture-sink.sh", UDim2.new(1, -16, 0, 40), UDim2.fromOffset(8, 30), 12)
	local ScrollFrame = Instance.new("ScrollingFrame")
	ScrollFrame.Size = UDim2.new(1, -16, 1, -80)
	ScrollFrame.Position = UDim2.fromOffset(8, 72)
	ScrollFrame.BackgroundTransparency = 1
	ScrollFrame.BorderSizePixel = 0
	ScrollFrame.CanvasSize = UDim2.fromOffset(0, 0)
	ScrollFrame.AutomaticCanvasSize = Enum.AutomaticSize.Y
	ScrollFrame.Parent = Frame
	local ListLayout = Instance.new("UIListLayout")
	ListLayout.Padding = UDim.new(0, 4)
	ListLayout.Parent = ScrollFrame
	
	local function render()
		-- upvalues: ScrollFrame (copy), p2 (copy), label (upval), describe (upval), CaptureSinkSh (copy), TextBox (copy)
		for _, Frame in ScrollFrame:GetChildren() do
			if Frame:IsA("Frame") then
				Frame:Destroy()
			end
		end
		for _, value in p2.entries() do
			local Frame1 = Instance.new("Frame")
			Frame1.Size = UDim2.new(1, -8, 0, 56)
			Frame1.BackgroundColor3 = Color3.fromRGB(44, 44, 52)
			Frame1.BackgroundTransparency = 0
			Frame1.BorderSizePixel = 0
			Frame1.LayoutOrder = -value.id
			Frame1.Parent = ScrollFrame
			label(Frame1, describe(value), UDim2.new(1, -80, 1, -4), UDim2.fromOffset(4, 2), 11)
			local Button = Instance.new("TextButton")
			Button.Size = UDim2.fromOffset(64, 28)
			Button.Position = UDim2.new(1, -70, 0, 4)
			Button.Text = "Save"
			Button.Font = Enum.Font.Code
			Button.TextSize = 14
			Button.BackgroundColor3 = Color3.fromRGB(60, 130, 80)
			Button.BackgroundTransparency = 0
			Button.TextColor3 = Color3.new(1, 1, 1)
			Button.Parent = Frame1
			Button.Activated:Connect(function()
				-- upvalues: CaptureSinkSh (upval), p2 (upval), value (copy), TextBox (upval)
				CaptureSinkSh.Text = "saving..."
				p2.save(value.id, TextBox.Text, function(Text)
					-- upvalues: CaptureSinkSh (upval)
					CaptureSinkSh.Text = Text
					print(`[SduiCapture] {Text}`)
				end)
			end)
		end
	end
	
	local SubscribeResult = p2.subscribe(render)
	render()
	
	return function()
		-- upvalues: SubscribeResult (copy), SduiCapturePanel (copy)
		SubscribeResult()
		SduiCapturePanel:Destroy()
	end
end