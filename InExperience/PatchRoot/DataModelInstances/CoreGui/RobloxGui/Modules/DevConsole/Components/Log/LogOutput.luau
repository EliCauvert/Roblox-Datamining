-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 10.2ms ]]

local TextService = game:GetService("TextService")
local RoactModule = require(game:GetService("CorePackages").Packages.Roact)
local DevConsoleFixMultilineContext = game:DefineFastFlag("DevConsoleFixMultilineContext", false)
local BannerButtonModule = require(script.Parent.Parent.Parent.Components.BannerButton)
local ConstantsModule = require(script.Parent.Parent.Parent.Constants)
local MainWindow = ConstantsModule.DefaultFontSize.MainWindow
local Log = ConstantsModule.Font.Log
local IconHeight = ConstantsModule.LogFormatting.IconHeight
local TextFrameHeight = ConstantsModule.LogFormatting.TextFrameHeight
local TextFramePadding = ConstantsModule.LogFormatting.TextFramePadding
local MaxStringSize = ConstantsModule.LogFormatting.MaxStringSize

local function countTextLinesInKeyValuePair(p1, p2): number
	local _, Replaced2 = string.gsub(`{p1}: {p2}`, "\n", "")
	
	return Replaced2 + 1
end

local function countContextLines(Context, A: number): number
	-- upvalues: DevConsoleFixMultilineContext (copy), countContextLines (copy)
	local Total = 0
	
	for i, Value in Context do
		if i ~= "_expanded" then
			local Enabled: boolean = type(Value) == "table" and A + 1 < 3
			
			if DevConsoleFixMultilineContext and not Enabled then
				local _, Replaced2 = string.gsub(`{tostring(i)}: {tostring(Value)}`, "\n", "")
				Total += Replaced2 + 1
			else
				Total += 1
			end
			if Enabled and Value._expanded then
				Total += countContextLines(Value, A + 1)
			end
		end
	end
	return Total
end

local LogOutput = RoactModule.Component:extend("LogOutput")

function LogOutput.init(p1, p2)
	-- upvalues: RoactModule (copy)
	local InitLogOutputResult = p2.initLogOutput and p2.initLogOutput()
	
	function p1.onCanvasChange()
		-- upvalues: p1 (copy)
		local Current = p1.ref.current
		
		if Current then
			local CanvasPosition = Current.CanvasPosition
			local AbsoluteSize = Current.AbsoluteSize
			
			if p1.state.canvasPos ~= CanvasPosition or p1.state.absSize ~= AbsoluteSize then
				p1:setState({
					canvasPos = CanvasPosition,
					absSize = AbsoluteSize,
					autoScroll = Current.CanvasPosition.Y + Current.AbsoluteSize.Y == Current.CanvasSize.Y.Offset
				})
			end
		end
	end
	
	p1.ref = RoactModule.createRef()
	p1.state = {
		autoScroll = true,
		wordWrap = true,
		logData = InitLogOutputResult,
		absSize = Vector2.new(),
		canvasPos = Vector2.new()
	}
end

function LogOutput.willUpdate(p1, _, _)
	p1._canvasSignal:Disconnect()
	p1._absSizeSignal:Disconnect()
end

function LogOutput.didUpdate(p1)
	p1._canvasSignal = p1.ref.current:GetPropertyChangedSignal("CanvasPosition"):Connect(p1.onCanvasChange)
	p1._absSizeSignal = p1.ref.current:GetPropertyChangedSignal("AbsoluteSize"):Connect(p1.onCanvasChange)
	
	if p1.state.autoScroll then
		local Current = p1.ref.current
		
		if Current then
			Current.CanvasPosition = Vector2.new(Current.CanvasPosition.X, p1.ref.current.CanvasSize.Y.Offset + p1.ref.current.AbsoluteSize.Y)
		end
	end
end

function LogOutput.didMount(p1)
	-- upvalues: TextFrameHeight (copy), TextFramePadding (copy)
	p1.logConnector = p1.props.targetSignal:Connect(function(LogData)
		-- upvalues: p1 (copy), TextFrameHeight (upval), TextFramePadding (upval)
		if p1.state.autoScroll or LogData:getSize() ~= LogData:getMaxSize() then
			p1:setState({ logData = LogData })
			
			return
		end
		local CanvasPos = p1.state.canvasPos
		local Y = CanvasPos.Y
		local BackResult = LogData:back()
		
		if BackResult then
			local Y1 = BackResult.Dims.Y
			local XDelta = p1.state.absSize.X - TextFrameHeight
			
			if p1.state.wordWrap and XDelta > 0 then
				Y1 = math.ceil(BackResult.Dims.Y * math.ceil(BackResult.Dims.X / XDelta))
			end
			Y = math.max(0, Y - Y1 - TextFramePadding)
		end
		p1:setState({
			logData = LogData,
			canvasPos = Vector2.new(CanvasPos.X, Y)
		})
	end)
	p1._canvasSignal = p1.ref.current:GetPropertyChangedSignal("CanvasPosition"):Connect(p1.onCanvasChange)
	p1._absSizeSignal = p1.ref.current:GetPropertyChangedSignal("AbsoluteSize"):Connect(p1.onCanvasChange)
	
	if p1.ref.current.AbsoluteSize.Magnitude > 0 then
		p1:setState({ absSize = p1.ref.current.AbsoluteSize })
	end
end

function LogOutput.willUnmount(p1)
	p1.logConnector:Disconnect()
	p1.logConnector = nil
end

function LogOutput.render(p1)
	-- upvalues: TextFrameHeight (copy), RoactModule (copy), BannerButtonModule (copy), MainWindow (copy), Log (copy), DevConsoleFixMultilineContext (copy), TextFramePadding (copy), countContextLines (copy), ConstantsModule (copy), IconHeight (copy), MaxStringSize (copy), TextService (copy)
	local LayoutOrder = p1.props.layoutOrder
	local Size = p1.props.size
	local LogData = p1.state.logData
	local AbsSize = p1.state.absSize
	local CanvasPos = p1.state.canvasPos
	local WordWrap = p1.state.wordWrap
	local Frames = {}
	local LayoutOrder1 = 1
	local YOffset1 = 0
	
	if p1.ref.current and LogData then
		local XDelta = AbsSize.X - TextFrameHeight
		local YOffset = -1
		local A = 0
		
		local function createOnButtonPress(p2)
			-- upvalues: p1 (copy)
			return function()
				-- upvalues: p2 (copy), p1 (upval)
				p2.Expanded = not p2.Expanded
				p1:setState({})
			end
		end
		
		local function addContextEntries(TextLabels, Context, TextColor3, p2: number, p3)
			-- upvalues: RoactModule (upval), BannerButtonModule (upval), MainWindow (upval), p1 (copy), Log (upval), addContextEntries (copy), DevConsoleFixMultilineContext (upval), TextFramePadding (upval)
			if p2 >= 3 then return end
			local List = {}
			
			for i in Context do
				if i ~= "_expanded" then
					table.insert(List, i)
				end
			end
			table.sort(List, function(A, B): boolean
				return tostring(A) < tostring(B)
			end)
			local A = p2 * 20 + 20
			
			for _, Value in List do
				local ContextEntry = Context[Value]
				p3.i += 1
				local I = p3.i
				local Text: string = `Ctx_{p2}_{tostring(Value)}`
				
				if type(ContextEntry) == "table" and p2 + 1 < 3 then
					TextLabels[Text] = RoactModule.createElement(BannerButtonModule, {
						isExpandable = true,
						hideLines = true,
						size = UDim2.new(1, 0, 0, MainWindow),
						isExpanded = ContextEntry._expanded,
						layoutOrder = I,
						onButtonPress = function()
							-- upvalues: ContextEntry (copy), p1 (upval)
							ContextEntry._expanded = not ContextEntry._expanded
							p1:setState({})
						end
					}, {
						Label = RoactModule.createElement("TextLabel", {
							BackgroundTransparency = 1,
							Text = `{tostring(Value)}: \{...}`,
							TextSize = MainWindow,
							Font = Log,
							TextColor3 = TextColor3,
							Size = UDim2.new(1, -(A + 20), 1, 0),
							Position = UDim2.fromOffset(A + 20, 0),
							TextXAlignment = Enum.TextXAlignment.Left
						})
					})
					
					if ContextEntry._expanded then
						addContextEntries(TextLabels, ContextEntry, TextColor3, p2 + 1, p3)
					end
				elseif DevConsoleFixMultilineContext then
					local _, Replaced2 = string.gsub(`{tostring(Value)}: {tostring(ContextEntry)}`, "\n", "")
					local NewReplaced = Replaced2 + 1
					TextLabels[Text] = RoactModule.createElement("TextLabel", {
						BackgroundTransparency = 1,
						Text = `{tostring(Value)}: {tostring(ContextEntry)}`,
						TextSize = MainWindow,
						Font = Log,
						TextColor3 = TextColor3,
						Size = UDim2.new(1, 0, 0, NewReplaced * MainWindow + (NewReplaced - 1) * TextFramePadding),
						LayoutOrder = I,
						TextXAlignment = Enum.TextXAlignment.Left
					}, {
						Padding = RoactModule.createElement("UIPadding", { PaddingLeft = UDim.new(0, A + 20) })
					})
				else
					TextLabels[Text] = RoactModule.createElement("TextLabel", {
						BackgroundTransparency = 1,
						Text = `{tostring(Value)}: {tostring(ContextEntry)}`,
						TextSize = MainWindow,
						Font = Log,
						TextColor3 = TextColor3,
						Size = UDim2.new(1, 0, 0, MainWindow),
						LayoutOrder = I,
						TextXAlignment = Enum.TextXAlignment.Left
					}, {
						Padding = RoactModule.createElement("UIPadding", { PaddingLeft = UDim.new(0, A + 20) })
					})
				end
			end
		end
		
		local IteratorResult = LogData:iterator()
		local Key = IteratorResult:next()
		while Key do
			local Key1 = Key
			local Message = Key1.Message
			local CharCount = Key1.CharCount
			local CeiledY = if WordWrap and XDelta > 0 then math.ceil(Key1.Dims.Y * math.ceil(Key1.Dims.X / XDelta)) else Key1.Dims.Y
			local YOffset3 = 0
			
			if Key1.Context then
				YOffset3 = MainWindow + TextFramePadding
				
				if Key1.Expanded then
					YOffset3 += countContextLines(Key1.Context, 0) * (MainWindow + TextFramePadding)
				end
			end
			local YOffset2 = CeiledY + YOffset3
			LayoutOrder1 += 1
			
			if CanvasPos.Y <= YOffset1 + YOffset2 then
				if A < AbsSize.Y then
					local Text = ConstantsModule.Color.Text
					local Error = ""
					
					if Key1.Type == Enum.MessageType.MessageOutput.Value then
						Text = ConstantsModule.Color.Text
					elseif Key1.Type == Enum.MessageType.MessageInfo.Value then
						Text = ConstantsModule.Color.HighlightBlue
						Error = ConstantsModule.Image.Info
					elseif Key1.Type == Enum.MessageType.MessageWarning.Value then
						Text = ConstantsModule.Color.WarningYellow
						Error = ConstantsModule.Image.Warning
					elseif Key1.Type == Enum.MessageType.MessageError.Value then
						Text = ConstantsModule.Color.ErrorRed
						Error = ConstantsModule.Image.Error
					end
					local TextLabels = {}
					
					if Key1.Context then
						TextLabels.Layout = RoactModule.createElement("UIListLayout", {
							SortOrder = Enum.SortOrder.LayoutOrder,
							Padding = UDim.new(0, TextFramePadding)
						})
						TextLabels.Header = RoactModule.createElement(BannerButtonModule, {
							isExpandable = true,
							layoutOrder = 0,
							hideLines = true,
							size = UDim2.new(1, 0, 0, MainWindow),
							isExpanded = Key1.Expanded,
							onButtonPress = function()
								-- upvalues: Key1 (copy), p1 (copy)
								Key1.Expanded = not Key1.Expanded
								p1:setState({})
							end
						}, {
							Label = RoactModule.createElement("TextLabel", {
								Text = "Context: {...}",
								BackgroundTransparency = 1,
								TextSize = MainWindow,
								Font = Log,
								TextColor3 = Text,
								Size = UDim2.new(1, -20, 1, 0),
								Position = UDim2.fromOffset(20, 0),
								TextXAlignment = Enum.TextXAlignment.Left
							})
						})
						
						if Key1.Expanded then
							addContextEntries(TextLabels, Key1.Context, Text, 0, { i = 0 })
						end
					end
					Frames[LayoutOrder1] = RoactModule.createElement("Frame", {
						BackgroundTransparency = 1,
						Size = UDim2.new(1, 0, 0, YOffset2),
						LayoutOrder = LayoutOrder1
					}, {
						image = RoactModule.createElement("ImageLabel", {
							BackgroundTransparency = 1,
							Image = Error,
							Size = UDim2.new(0, IconHeight, 0, IconHeight),
							Position = UDim2.new(0, IconHeight / 4, 0, (MainWindow - IconHeight) / 2)
						}),
						msg = RoactModule.createElement("TextLabel", {
							BackgroundTransparency = 1,
							Text = Message,
							TextColor3 = Text,
							TextSize = MainWindow,
							Font = Log,
							TextXAlignment = Enum.TextXAlignment.Left,
							TextWrapped = WordWrap,
							Size = UDim2.new(1, 0, 0, CeiledY),
							Position = UDim2.new(0, TextFrameHeight, 0, 0)
						}),
						context = Key1.Context and RoactModule.createElement("Frame", {
							BackgroundTransparency = 1,
							Size = UDim2.new(1, -TextFrameHeight, 0, YOffset3),
							Position = UDim2.new(0, TextFrameHeight, 0, CeiledY + TextFramePadding)
						}, TextLabels)
					})
				end
				if YOffset < 0 then
					YOffset = YOffset1
				else
					A = A + YOffset2 + TextFramePadding
				end
			end
			YOffset1 = YOffset1 + YOffset2 + TextFramePadding
			
			if CharCount < MaxStringSize then
				Key = IteratorResult:next()
			else
				local Formatted = string.format(" -- Could not display entire %d character message because message exceeds max displayable length of %d", CharCount, MaxStringSize)
				Key = {
					Message = Formatted,
					CharCount = #Formatted,
					Type = Key1.Type,
					Dims = TextService:GetTextSize(Formatted, MainWindow, Log, Vector2.new())
				}
			end
		end
		Frames.UIListLayout = RoactModule.createElement("UIListLayout", {
			HorizontalAlignment = Enum.HorizontalAlignment.Left,
			VerticalAlignment = Enum.VerticalAlignment.Top,
			SortOrder = Enum.SortOrder.LayoutOrder,
			Padding = UDim.new(0, TextFramePadding)
		})
		Frames.WindowingPadding = RoactModule.createElement("Frame", {
			BackgroundTransparency = 1,
			LayoutOrder = 1,
			Size = UDim2.new(1, 0, 0, YOffset)
		})
	end
	return RoactModule.createElement("ScrollingFrame", {
		Size = Size,
		BackgroundTransparency = 1,
		VerticalScrollBarInset = 1,
		ScrollBarThickness = 6,
		CanvasSize = UDim2.new(0, 0, 0, YOffset1),
		CanvasPosition = CanvasPos,
		LayoutOrder = LayoutOrder,
		[RoactModule.Ref] = p1.ref
	}, Frames)
end

return LogOutput