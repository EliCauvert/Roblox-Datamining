-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 4.3ms ]]

local Parent = script:FindFirstAncestor("AuthCommon").Parent
local CryoModule = require(Parent.Cryo)
local RoactModule = require(Parent.Roact)
local Immutable = require(Parent.AppCommonLib).Immutable
local Symbol = require(Parent.AppCommonLib).Symbol
local Module = {
	FitAxis = {
		Width = Symbol.named("Width"),
		Height = Symbol.named("Height"),
		Both = Symbol.named("Both")
	}
}

function Module.wrap(p1)
	-- upvalues: RoactModule (copy), Module (copy), Immutable (copy), CryoModule (copy)
	local ExtendResult = RoactModule.PureComponent:extend(("FitChildren(%s)"):format((tostring(p1))))
	
	function ExtendResult.disconnectSignals(p2)
		for _, Signal in ipairs(p2.signals) do
			Signal:Disconnect()
		end
	end
	
	function ExtendResult.resize(p3)
		-- upvalues: Module (upval)
		local Props = p3.props
		local FitFields = Props.fitFields or (if Props.fitAxis then { Size = Props.fitAxis } else { Size = Module.FitAxis.Both })
		p3:disconnectSignals()
		p3.signals = {}
		local Current = p3.ref.current
		
		if Current == nil then return end
		local UIGridStyleLayout = Current:FindFirstChildWhichIsA("UIGridStyleLayout")
		
		if UIGridStyleLayout then
			table.insert(p3.signals, (UIGridStyleLayout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
				-- upvalues: UIGridStyleLayout (copy), p3 (copy), FitFields (ref)
				local AbsoluteContentSize = UIGridStyleLayout.AbsoluteContentSize
				p3:applyFit(FitFields, AbsoluteContentSize.x, AbsoluteContentSize.y)
			end)))
			local AbsoluteContentSize = UIGridStyleLayout.AbsoluteContentSize
			p3:applyFit(FitFields, AbsoluteContentSize.x, AbsoluteContentSize.y)
		else
			p3:resizeFromChildren(FitFields)
			
			for _, Gui in ipairs((Current:GetChildren())) do
				if Gui:IsA("GuiBase2d") then
					table.insert(p3.signals, (Gui:GetPropertyChangedSignal("Size"):Connect(function()
						-- upvalues: p3 (copy), FitFields (ref)
						p3:resizeFromChildren(FitFields)
					end)))
					table.insert(p3.signals, (Gui:GetPropertyChangedSignal("Position"):Connect(function()
						-- upvalues: p3 (copy), FitFields (ref)
						p3:resizeFromChildren(FitFields)
					end)))
				end
			end
		end
	end
	
	function ExtendResult.resizeFromChildren(p4, FitFields)
		local Current = p4.ref.current
		
		if Current == nil then return end
		local AbsolutePosition = Current.AbsolutePosition
		local Children = Current:GetChildren()
		local Largest = 0
		local Largest1 = 0
		
		for _, Gui in ipairs(Children) do
			if Gui:IsA("GuiBase2d") then
				local AbsoluteSize = Gui.AbsoluteSize
				local AbsolutePosition1 = Gui.AbsolutePosition
				Largest = math.max(Largest, AbsolutePosition1.x - AbsolutePosition.x + AbsoluteSize.x)
				Largest1 = math.max(Largest1, AbsolutePosition1.y - AbsolutePosition.y + AbsoluteSize.y)
			end
		end
		p4:applyFit(FitFields, Largest, Largest1)
	end
	
	function ExtendResult.applyFit(p5, FitFields, X, Y)
		-- upvalues: Module (upval)
		local Props = p5.props
		local Current = p5.ref.current
		
		if Current == nil then return end
		local UIPadding = Current:FindFirstChildOfClass("UIPadding")
		local Size = Props.Size or UDim2.new(0, 0, 0, 0)
		local Width = Module.FitAxis.Width
		local Height = Module.FitAxis.Height
		
		local function calculateAxis(Both, Height, p6, X, p7, p8)
			-- upvalues: Module (upval), UIPadding (copy)
			local v1 = nil
			
			if Both ~= Height and Both ~= Module.FitAxis.Both then
				return X.Scale, X.Offset
			end
			local A = 0
			
			if not UIPadding then
				return A, p6
			end
			local NewScale = UIPadding[p7].Scale + UIPadding[p8].Scale
			local NewOffset = UIPadding[p7].Offset + UIPadding[p8].Offset
			
			if NewScale == 1 then
				error("Can not apply FitChildren to a component with 100% padding width")
				
				return A, v1
			else
				return A, (p6 + NewOffset) / (1 - NewScale)
			end
		end
		
		for i, FitField in pairs(FitFields) do
			local PaddingLeft, PaddingLeft2 = calculateAxis(FitField, Width, X, Size.X, "PaddingLeft", "PaddingRight")
			local PaddingTop, PaddingTop2 = calculateAxis(FitField, Height, Y, Size.Y, "PaddingTop", "PaddingBottom")
			Current[i] = UDim2.new(PaddingLeft, PaddingLeft2, PaddingTop, PaddingTop2)
		end
	end
	
	function ExtendResult.init(p6)
		-- upvalues: ExtendResult (copy), RoactModule (upval)
		p6.signals = {}
		local ForwardRefFunction = p6.props.forwardRef
		assert(type(ForwardRefFunction) ~= "function", ("%s does not support function ref forwarding"):format((tostring(ExtendResult))))
		p6.ref = ForwardRefFunction or RoactModule.createRef()
	end
	
	function ExtendResult.render(p6)
		-- upvalues: Immutable (upval), RoactModule (upval), p1 (copy)
		local FitAxis = Immutable.RemoveFromDictionary(p6.props, "fitAxis", "fitFields", "forwardRef")
		FitAxis[RoactModule.Ref] = p6.ref
		
		return RoactModule.createElement(p1, FitAxis)
	end
	
	function ExtendResult.didMount(p6)
		p6:resize()
	end
	
	function ExtendResult.didUpdate(p6)
		p6:resize()
	end
	
	function ExtendResult.willUnmount(p6)
		p6:disconnectSignals()
	end
	
	return RoactModule.forwardRef(function(p6, ForwardRef)
		-- upvalues: RoactModule (upval), ExtendResult (copy), CryoModule (upval)
		return RoactModule.createElement(ExtendResult, CryoModule.Dictionary.join(p6, { forwardRef = ForwardRef }))
	end)
end

Module.FitFrame = Module.wrap("Frame")
Module.FitScrollingFrame = Module.wrap("ScrollingFrame")
Module.FitTextButton = Module.wrap("TextButton")

return Module