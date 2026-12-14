local ReactCompilerRuntimeModule = require(game:GetService("CorePackages").Packages.ReactCompilerRuntime)
local Foundation = script:FindFirstAncestor("Foundation")
local ReactModule = require(Foundation.Parent.React)
local GetTestIdTagModule = require(Foundation.Utility.getTestIdTag)
local UseTokensModule = require(Foundation.Providers.Style.useTokens)
local _UDim2 = UDim2.fromScale(1, 0)

local function _(LayoutOrder, p1)
	-- upvalues: ReactModule (copy), _UDim2 (copy)
	return ReactModule.createElement("Frame", {
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		AutomaticSize = Enum.AutomaticSize.Y,
		LayoutOrder = LayoutOrder,
		Size = _UDim2
	}, p1)
end

local UIListLayouts = {
	function(LayoutOrder, p1)
		-- upvalues: ReactModule (copy), _UDim2 (copy)
		return ReactModule.createElement("Frame", {
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			AutomaticSize = Enum.AutomaticSize.Y,
			LayoutOrder = LayoutOrder,
			Size = _UDim2
		}, p1)
	end,
	false,
	false,
	{ "Padding", plain = true },
	false,
	{ "Size", plain = true },
	{ plainKeys = true }
}

local function BaseTileContent(Frame: Frame)
	-- upvalues: ReactCompilerRuntimeModule (copy), BaseTileContent (copy), UseTokensModule (copy), UIListLayouts (copy), _UDim2 (copy), ReactModule (copy), GetTestIdTagModule (copy)
	local CgResult = ReactCompilerRuntimeModule.cg(42, BaseTileContent)
	local UseTokensModuleResult = UseTokensModule()
	local HasContentAction = Frame.contentAction ~= nil
	local Small = UseTokensModuleResult.Gap.Small
	local _UDim = UDim.new(0, if Frame.isContained then UseTokensModuleResult.Padding.Medium else UseTokensModuleResult.Padding.Small)
	local _UDim1 = if Frame.isContained then _UDim else nil
	local Size1200 = UseTokensModuleResult.Size.Size_1200
	local CgResultEntry = CgResult[2]
	
	if CgResult[1] ~= Frame.title then
		CgResultEntry = UIListLayouts[1](1, Frame.title)
		CgResult[1] = Frame.title
		CgResult[2] = CgResultEntry
	end
	local Metadata = nil
	if Frame.metadata == nil then
		Metadata = nil
	else
		local CgResultEntry1 = CgResult[4]
		
		if CgResult[3] ~= Frame.metadata then
			CgResultEntry1 = UIListLayouts[1](2, Frame.metadata)
			CgResult[3] = Frame.metadata
			CgResult[4] = CgResultEntry1
		end
		Metadata = CgResultEntry1
	end
	local Footer = nil
	if Frame.footer == nil then
		Footer = nil
	else
		local CgResultEntry2 = CgResult[6]
		
		if CgResult[5] ~= Frame.testId then
			CgResultEntry2 = {
				BackgroundTransparency = 1,
				BorderSizePixel = 0,
				LayoutOrder = 3,
				AutomaticSize = Enum.AutomaticSize.Y,
				Size = _UDim2,
				[ReactModule.Tag] = GetTestIdTagModule(("" .. tostring(Frame.testId)) .. "--footer")
			}
			CgResult[5] = Frame.testId
			CgResult[6] = CgResultEntry2
		end
		local _UDim3 = UDim.new(0, Small)
		local _ = CgResult[10]
		local CgResultEntry3 = CgResult[11]
		
		if CgResult[7] ~= Frame.footer or CgResult[8] ~= CgResultEntry2 or CgResult[9] ~= _UDim3 then
			local UIPadding = ReactCompilerRuntimeModule.el("UIPadding", { PaddingTop = _UDim3 }, nil, ReactCompilerRuntimeModule.P)
			CgResultEntry3 = ReactModule.createElement("Frame", CgResultEntry2, { Padding = UIPadding, Content = Frame.footer })
			CgResult[7] = Frame.footer
			CgResult[8] = CgResultEntry2
			CgResult[9] = _UDim3
			CgResult[10] = UIPadding
			CgResult[11] = CgResultEntry3
		end
		Footer = CgResultEntry3
	end
	local CgResultEntry4 = CgResult[14]
	
	if CgResult[12] ~= _UDim or CgResult[13] ~= _UDim1 then
		CgResultEntry4 = ReactCompilerRuntimeModule.el("UIPadding", {
			PaddingTop = _UDim,
			PaddingBottom = _UDim1,
			PaddingLeft = _UDim1,
			PaddingRight = _UDim1
		}, nil, ReactCompilerRuntimeModule.PK)
		CgResult[12] = _UDim
		CgResult[13] = _UDim1
		CgResult[14] = CgResultEntry4
	end
	local UIListLayout = UIListLayouts[2]
	
	if UIListLayout == false then
		UIListLayout = ReactCompilerRuntimeModule.el("UIListLayout", {
			FillDirection = Enum.FillDirection.Vertical,
			SortOrder = Enum.SortOrder.LayoutOrder
		})
		UIListLayouts[2] = UIListLayout
	end
	local Size800 = UseTokensModuleResult.Size.Size_800
	local CgResultEntry5 = CgResult[27]
	
	if CgResult[15] ~= Frame.LayoutOrder or CgResult[16] ~= Frame.contentAction or CgResult[17] ~= Frame.onAbsoluteSizeChanged or CgResult[18] ~= Frame.testId or CgResult[19] ~= Small or CgResult[20] ~= Size1200 or CgResult[21] ~= Size800 or CgResult[22] ~= HasContentAction or CgResult[23] ~= CgResultEntry or CgResult[24] ~= Metadata or CgResult[25] ~= Footer or CgResult[26] ~= CgResultEntry4 then
		local config = {
			Padding = CgResultEntry4,
			Layout = UIListLayout,
			Footer = Footer
		}
		
		if HasContentAction then
			local UIListLayout1 = UIListLayouts[3]
			
			if UIListLayout1 == false then
				UIListLayout1 = {
					BackgroundTransparency = 1,
					BorderSizePixel = 0,
					LayoutOrder = 1,
					AutomaticSize = Enum.AutomaticSize.Y,
					Size = _UDim2
				}
				UIListLayouts[3] = UIListLayout1
			end
			local _UDim2 = UDim.new(0, Small)
			local CgResultEntry6 = CgResult[29]
			
			if CgResult[28] ~= _UDim2 then
				CgResultEntry6 = ReactCompilerRuntimeModule.el("UIListLayout", {
					FillDirection = Enum.FillDirection.Horizontal,
					Padding = _UDim2,
					SortOrder = Enum.SortOrder.LayoutOrder,
					VerticalAlignment = Enum.VerticalAlignment.Top
				}, nil, UIListLayouts[4])
				CgResult[28] = _UDim2
				CgResult[29] = CgResultEntry6
			end
			local _UDim2_1 = UDim2.new(1, -(Size1200 + Small), 0, 0)
			local UIListLayout2 = UIListLayouts[5]
			
			if UIListLayout2 == false then
				UIListLayout2 = ReactCompilerRuntimeModule.el("UIListLayout", {
					FillDirection = Enum.FillDirection.Vertical,
					SortOrder = Enum.SortOrder.LayoutOrder
				})
				UIListLayouts[5] = UIListLayout2
			end
			local CgResultEntry7 = CgResult[33]
			
			if CgResult[30] ~= CgResultEntry or CgResult[31] ~= Metadata or CgResult[32] ~= _UDim2_1 then
				CgResultEntry7 = ReactCompilerRuntimeModule.el("Frame", {
					BackgroundTransparency = 1,
					BorderSizePixel = 0,
					LayoutOrder = 1,
					AutomaticSize = Enum.AutomaticSize.Y,
					Size = _UDim2_1
				}, {
					Layout = UIListLayout2,
					Title = CgResultEntry,
					Metadata = Metadata
				}, UIListLayouts[6])
				CgResult[30] = CgResultEntry
				CgResult[31] = Metadata
				CgResult[32] = _UDim2_1
				CgResult[33] = CgResultEntry7
			end
			local Size800_1 = UseTokensModuleResult.Size.Size_800
			local CgResultEntry8 = CgResult[38]
			
			if CgResult[34] ~= Frame.contentAction or CgResult[35] ~= Frame.testId or CgResult[36] ~= Size1200 or CgResult[37] ~= Size800_1 then
				CgResultEntry8 = ReactCompilerRuntimeModule.jsx("Frame", {
					BackgroundTransparency = 1,
					BorderSizePixel = 0,
					LayoutOrder = 2,
					Size = UDim2.fromOffset(Size1200, UseTokensModuleResult.Size.Size_800),
					[ReactModule.Tag] = GetTestIdTagModule(("" .. tostring(Frame.testId)) .. "--content-action")
				}, { Content = Frame.contentAction })
				local TestId = Frame.testId
				CgResult[34] = Frame.contentAction
				CgResult[35] = TestId
				CgResult[36] = Size1200
				CgResult[37] = Size800_1
				CgResult[38] = CgResultEntry8
			end
			local Frame1 = CgResult[42]
			
			if CgResult[39] ~= CgResultEntry6 or (CgResult[40] ~= CgResultEntry7 or CgResult[41] ~= CgResultEntry8) then
				Frame1 = ReactCompilerRuntimeModule.els("Frame", UIListLayout1, {
					Layout = CgResultEntry6,
					Text = CgResultEntry7,
					ContentAction = CgResultEntry8
				}, UIListLayouts[7])
				CgResult[39] = CgResultEntry6
				CgResult[40] = CgResultEntry7
				CgResult[41] = CgResultEntry8
				CgResult[42] = Frame1
			end
			config.Header = Frame1
		else
			config.Title = CgResultEntry
			config.Metadata = Metadata
		end
		CgResultEntry5 = ReactCompilerRuntimeModule.jsx("Frame", {
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			AutomaticSize = Enum.AutomaticSize.Y,
			LayoutOrder = Frame.LayoutOrder,
			Size = _UDim2,
			[ReactModule.Change.AbsoluteSize] = Frame.onAbsoluteSizeChanged,
			[ReactModule.Tag] = GetTestIdTagModule(("" .. tostring(Frame.testId)) .. "--content")
		}, config)
		local ContentAction = Frame.contentAction
		local OnAbsoluteSizeChanged = Frame.onAbsoluteSizeChanged
		local TestId = Frame.testId
		CgResult[15] = Frame.LayoutOrder
		CgResult[16] = ContentAction
		CgResult[17] = OnAbsoluteSizeChanged
		CgResult[18] = TestId
		CgResult[19] = Small
		CgResult[20] = Size1200
		CgResult[21] = Size800
		CgResult[22] = HasContentAction
		CgResult[23] = CgResultEntry
		CgResult[24] = Metadata
		CgResult[25] = Footer
		CgResult[26] = CgResultEntry4
		CgResult[27] = CgResultEntry5
	end
	return CgResultEntry5
end

return ReactModule.memo(BaseTileContent)