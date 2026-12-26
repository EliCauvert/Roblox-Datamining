-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 6.9ms ]]

local SocialLibraries = script:FindFirstAncestor("SocialLibraries")
local DependenciesModule = require(SocialLibraries.dependencies)
local Roact = DependenciesModule.Roact
local Cryo = DependenciesModule.Cryo
local UIBlox = DependenciesModule.UIBlox
local GetTextBoundsAsyncFunction = DependenciesModule.Foundation.Utility.getTextBoundsAsync
local Components = SocialLibraries.Components
local AlertViewLabelModule = require(Components.AlertView.AlertViewLabel)
local AlertViewTextboxModule = require(Components.AlertView.AlertViewTextbox)
local AlertViewSoakAreaModule = require(Components.AlertView.AlertViewSoakArea)
local FitFrameVerticalModule = require(script.Parent.Parent.FitFrameVertical)
local InteractiveAlert = UIBlox.App.Dialog.Alert.InteractiveAlert
local AlertViewBuilder = Roact.Component:extend("AlertViewBuilder")
AlertViewBuilder.defaultProps = {
	bodyText = "",
	displayTextbox = false,
	title = "",
	childComponentWidth = 220,
	soakAreaTransparency = 0.5,
	inputLengthExceeded = nil,
	buttons = {},
	textboxes = {},
	onActivated = function() end,
	onModalClose = function() end,
	onModalStayOpen = function() end,
	onModalOpen = function() end,
	screenSize = Vector2.new(0, 0),
	soakAreaColor3 = Color3.fromRGB(255, 0, 255)
}

function AlertViewBuilder.init(p1)
	-- upvalues: Roact (copy), GetTextBoundsAsyncFunction (copy)
	local NumTextboxes = 0
	p1.refs = {}
	
	for i, _ in pairs(p1.props.textboxes) do
		p1.refs[i] = Roact.createRef()
		NumTextboxes += 1
	end
	p1.state = { numTextboxes = NumTextboxes }
	p1.isMounted = false
	p1.textMeasurements = {}
	
	function p1.flushTextMeasurements()
		-- upvalues: p1 (copy), GetTextBoundsAsyncFunction (upval)
		for i, TextMeasurement in p1.textMeasurements do
			if not p1.props.textboxes[i] then
				p1.textMeasurements[i] = nil
				continue
			end
			for i1, Value in TextMeasurement do
				if Value.height == nil and not Value.inFlight then
					Value.inFlight = true
					task.spawn(function()
						-- upvalues: GetTextBoundsAsyncFunction (upval), Value (copy), p1 (upval), i (copy), i1 (copy)
						local TextBoundsAsync = GetTextBoundsAsyncFunction(Value.text, Value.font, Value.fontSize, Value.width)
						Value.inFlight = false
						local TextMeasurement = p1.textMeasurements[i]
						
						if TextBoundsAsync and p1.isMounted and TextMeasurement and TextMeasurement[i1] == Value then
							Value.height = TextBoundsAsync.Y
							p1:setState(function(p2)
								return {
									textMeasurementVersion = (p2.textMeasurementVersion or 0) + 1
								}
							end)
						end
					end)
				end
			end
		end
	end
	
	function p1.scheduleTextMeasurementFlush()
		-- upvalues: p1 (copy)
		if not p1.textMeasurementFlushScheduled then
			p1.textMeasurementFlushScheduled = true
			task.defer(function()
				-- upvalues: p1 (upval)
				p1.textMeasurementFlushScheduled = false
				
				if p1.isMounted then
					p1.flushTextMeasurements()
				end
			end)
		end
	end
	
	function p1.calcTextboxTextHeight(p2, Text, p3, Key)
		-- upvalues: p1 (copy)
		if Text and Text ~= "" then
			local ScaledRelativeSize = p2.Font.Body.RelativeSize * p2.Font.BaseSize
			local BodyFont = p2.Font.Body.Font
			local ChildComponentWidth = p1.props.childComponentWidth
			local TextMeasurement1 = p1.textMeasurements[p3]
			
			if not TextMeasurement1 then
				TextMeasurement1 = {}
				p1.textMeasurements[p3] = TextMeasurement1
			end
			local TextMeasurementEntry = TextMeasurement1[Key]
			
			if TextMeasurementEntry and TextMeasurementEntry.text == Text and TextMeasurementEntry.font == BodyFont and TextMeasurementEntry.fontSize == ScaledRelativeSize and TextMeasurementEntry.width == ChildComponentWidth then
				return if TextMeasurementEntry.height == nil then ScaledRelativeSize else TextMeasurementEntry.height
			else
				TextMeasurement1[Key] = {
					inFlight = false,
					text = Text,
					font = BodyFont,
					fontSize = ScaledRelativeSize,
					width = ChildComponentWidth
				}
				p1.scheduleTextMeasurementFlush()
				
				return ScaledRelativeSize
			end
		else
			local TextMeasurement = p1.textMeasurements[p3]
			
			if TextMeasurement then
				TextMeasurement[Key] = nil
			end
			return 0
		end
	end
end

function AlertViewBuilder.didMount(p2)
	p2.isMounted = true
	p2.flushTextMeasurements()
	
	if type(p2.props.onModalOpen) == "function" then
		p2.props.onModalOpen()
	end
end

function AlertViewBuilder.didUpdate(p2)
	p2.flushTextMeasurements()
end

function AlertViewBuilder.willUnmount(p2)
	p2.isMounted = false
end

function AlertViewBuilder.reset(p2)
	for _, Ref in pairs(p2.refs) do
		if Ref.current then
			Ref.current.Text = ""
		end
	end
end

function AlertViewBuilder.makeButtonTable(p3)
	-- upvalues: Cryo (copy)
	local Config = { buttons = {} }
	
	for LayoutOrder, Button in ipairs(p3.props.buttons) do
		table.insert(Config.buttons, {})
		Config.buttons[LayoutOrder] = Cryo.Dictionary.join(Button, {
			props = Cryo.Dictionary.join(Button.props, {
				layoutOrder = LayoutOrder,
				onActivated = function()
					-- upvalues: p3 (copy), Button (copy)
					p3.props.onActivated()
					local T = {}
					
					for i, Ref in pairs(p3.refs) do
						T[i] = Ref.current and Ref.current.Text or ""
					end
					if Button.props.onActivated(T) then
						p3.props.onModalStayOpen()
					else
						p3:reset()
						p3:setState({ displayingModal = false })
						p3.props.onModalClose()
					end
				end
			})
		})
	end
	return Config
end

function AlertViewBuilder.makeTextboxList(p4, p5)
	-- upvalues: Roact (copy), FitFrameVerticalModule (copy), AlertViewTextboxModule (copy), AlertViewLabelModule (copy)
	local Elements = {}
	local Color = if p4.props.inputLengthExceeded then p5.Theme.Alert.Color else p5.Theme.TextDefault.Color
	
	for i, Textbox in pairs(p4.props.textboxes) do
		local BelowText = p4.calcTextboxTextHeight(p5, Textbox.belowText, i, "belowText")
		local WarningText = p4.calcTextboxTextHeight(p5, Textbox.warningText, i, "warningText")
		Elements[i] = Roact.createElement(FitFrameVerticalModule, {
			BorderSizePixel = 0,
			BackgroundTransparency = 1,
			width = UDim.new(1, 0),
			LayoutOrder = Textbox.LayoutOrder
		}, {
			[i] = Roact.createElement(AlertViewTextboxModule, {
				onTextChanged = Textbox.onTextChanged,
				PlaceholderText = Textbox.PlaceholderText,
				Text = Textbox.Text,
				LayoutOrder = 1,
				[Roact.Ref] = p4.refs[i]
			}),
			[i .. " Below Text"] = Textbox.belowText and Textbox.belowText ~= "" and Roact.createElement(AlertViewLabelModule, {
				BackgroundTransparency = 1,
				LayoutOrder = 2,
				Text = Textbox.belowText,
				TextXAlignment = Textbox.belowTextAlignment or Enum.TextXAlignment.Left,
				Size = UDim2.new(1, 0, 0, BelowText),
				TextColor3 = Color
			}) or nil,
			[i .. " Warning Text"] = Textbox.warningText and Textbox.warningText ~= "" and Roact.createElement(AlertViewLabelModule, {
				BackgroundTransparency = 1,
				LayoutOrder = 3,
				Text = Textbox.warningText,
				TextXAlignment = Enum.TextXAlignment.Left,
				Size = UDim2.new(1, 0, 0, WarningText),
				TextColor3 = p5.Theme.Alert.Color
			}) or nil
		})
	end
	return Elements
end

function AlertViewBuilder.makeMiddleContent(p6, p7)
	-- upvalues: Roact (copy), FitFrameVerticalModule (copy)
	local TextboxList = p6:makeTextboxList(p7)
	
	return if p6.state.numTextboxes == 0 then nil else function()
		-- upvalues: Roact (upval), FitFrameVerticalModule (upval), TextboxList (copy)
		return Roact.createElement(FitFrameVerticalModule, {
			BorderSizePixel = 0,
			BackgroundTransparency = 1,
			width = UDim.new(1, 0)
		}, {
			Textboxes = Roact.createElement(FitFrameVerticalModule, {
				BorderSizePixel = 0,
				BackgroundTransparency = 1,
				LayoutOrder = 1,
				width = UDim.new(1, 0)
			}, TextboxList)
		})
	end
end

function AlertViewBuilder.render(p6)
	-- upvalues: UIBlox (copy), Roact (copy), AlertViewSoakAreaModule (copy), InteractiveAlert (copy)
	assert(p6.props.displayTextbox or not p6.props.mandatoryInput)
	
	return UIBlox.Style.withStyle(function(p7)
		-- upvalues: p6 (copy), Roact (upval), AlertViewSoakAreaModule (upval), InteractiveAlert (upval)
		local ButtonTable = p6:makeButtonTable()
		local MiddleContent = p6:makeMiddleContent(p7)
		
		return Roact.createElement(AlertViewSoakAreaModule, {
			BackgroundColor3 = p6.props.soakAreaColor3,
			BackgroundTransparency = p6.props.soakAreaTransparency,
			Visible = p6.state.displayingModal
		}, {
			alertView = Roact.createElement(InteractiveAlert, {
				title = p6.props.title,
				bodyText = if p6.props.bodyText == "" then nil else p6.props.bodyText or nil,
				middleContent = MiddleContent,
				buttonStackInfo = ButtonTable,
				screenSize = p6.props.screenSize
			})
		})
	end)
end

return AlertViewBuilder