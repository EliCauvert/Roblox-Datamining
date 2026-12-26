-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.1ms ]]

local RoactModule = require(game:GetService("CorePackages").Packages.Roact)
local ConstantsModule = require(script.Parent.Parent.Parent.Constants)
local VoiceDebugSourceModule = require(script.Parent.VoiceDebugSource)
local List = {
	{
		label = "In-experience",
		source = VoiceDebugSourceModule.InExperience
	},
	{
		label = "Party voice",
		source = VoiceDebugSourceModule.Party
	}
}
local _UDim = UDim.new(0, 8)

local function resolveActivatedSource(Source, Source1) --[[ Line: 28 | Recovered 1 call inlined by the compiler ]]
	return if Source == Source1 then nil else Source1
end

local function Segment(p1, IsSourceMatch, LayoutOrder, p2)
	-- upvalues: ConstantsModule (copy), RoactModule (copy), _UDim (copy)
	return RoactModule.createElement("TextButton", {
		Text = p1.label,
		AutomaticSize = Enum.AutomaticSize.X,
		Size = UDim2.new(0, 0, 0, 20),
		LayoutOrder = LayoutOrder,
		Font = ConstantsModule.Font.MainWindow,
		TextSize = ConstantsModule.DefaultFontSize.MainWindow + -2,
		TextColor3 = IsSourceMatch and ConstantsModule.Color.Text or ConstantsModule.Color.BorderGray,
		BackgroundTransparency = 1,
		AutoButtonColor = false,
		[RoactModule.Event.Activated] = p2
	}, {
		Padding = RoactModule.createElement("UIPadding", { PaddingLeft = _UDim, PaddingRight = _UDim }),
		Underline = IsSourceMatch and RoactModule.createElement("Frame", {
			BorderSizePixel = 0,
			AnchorPoint = Vector2.new(0.5, 1),
			Position = UDim2.new(0.5, 0, 1, 0),
			Size = UDim2.new(1, -8, 0, 2),
			BackgroundColor3 = ConstantsModule.Color.SelectedBlue
		}) or nil
	})
end

return function(p1)
	-- upvalues: RoactModule (copy), List (copy), Segment (copy), resolveActivatedSource (copy)
	local Data = {
		UIListLayout = RoactModule.createElement("UIListLayout", {
			FillDirection = Enum.FillDirection.Horizontal,
			SortOrder = Enum.SortOrder.LayoutOrder
		})
	}
	
	for i, Value in List do
		Data[Value.source] = Segment(Value, p1.source == Value.source, i, function()
			-- upvalues: p1 (copy), Value (copy), resolveActivatedSource (upval)
			local Source = Value.source
			local ResolveActivatedSourceResult = resolveActivatedSource(p1.source, Source)
			
			if ResolveActivatedSourceResult then
				p1.onSourceChanged(ResolveActivatedSourceResult)
			end
		end)
	end
	return RoactModule.createElement("Frame", {
		BackgroundTransparency = 1,
		AutomaticSize = Enum.AutomaticSize.X,
		Size = UDim2.new(0, 0, 0, 20),
		LayoutOrder = p1.layoutOrder
	}, Data)
end