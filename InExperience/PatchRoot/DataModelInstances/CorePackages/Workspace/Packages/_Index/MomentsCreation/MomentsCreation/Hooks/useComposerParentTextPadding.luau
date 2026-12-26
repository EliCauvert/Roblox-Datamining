-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.4ms ]]

local ReactModule = require(script:FindFirstAncestor("MomentsCreation").Parent.React)
local _UDim = UDim.new(0, 0)

local function ensureUIPadding(Parent) --[[ Line: 37 | Recovered 1 call inlined by the compiler ]]
	local UIPadding = Parent:FindFirstChildOfClass("UIPadding")
	
	if UIPadding then
		return UIPadding
	else
		local Padding = Instance.new("UIPadding")
		Padding.Parent = Parent
		
		return Padding
	end
end

local function isZeroed(UIPadding): boolean
	-- upvalues: _UDim (copy)
	return UIPadding.PaddingTop == _UDim and (UIPadding.PaddingBottom == _UDim and UIPadding.PaddingLeft == _UDim) and UIPadding.PaddingRight == _UDim
end

local function relocateBoxPadding(Object)
	-- upvalues: _UDim (copy), ensureUIPadding (copy)
	local UIPadding = Object:FindFirstChildOfClass("UIPadding")
	
	if UIPadding == nil then return end
	if UIPadding.PaddingTop == _UDim and (UIPadding.PaddingBottom == _UDim and (UIPadding.PaddingLeft == _UDim and UIPadding.PaddingRight == _UDim)) then return end
	local Parent = Object.Parent
	
	if Parent == nil or not Parent:IsA("GuiObject") then return end
	local EnsureUIPaddingResult = ensureUIPadding(Parent)
	EnsureUIPaddingResult.PaddingTop = UIPadding.PaddingTop
	EnsureUIPaddingResult.PaddingBottom = UIPadding.PaddingBottom
	EnsureUIPaddingResult.PaddingLeft = UIPadding.PaddingLeft
	EnsureUIPaddingResult.PaddingRight = UIPadding.PaddingRight
	UIPadding.PaddingTop = _UDim
	UIPadding.PaddingBottom = _UDim
	UIPadding.PaddingLeft = _UDim
	UIPadding.PaddingRight = _UDim
end

local function tryRelocate(Descendant)
	-- upvalues: relocateBoxPadding (copy)
	local v1 = nil
	
	if Descendant:IsA("TextBox") then
		v1 = Descendant
	elseif Descendant:IsA("UIPadding") then
		local Parent = Descendant.Parent
		
		if Parent and Parent:IsA("TextBox") then
			v1 = Parent
		end
	end
	if v1 ~= nil and (v1.Name == "TextBox" or v1.Name == "MobileTextBox") then
		relocateBoxPadding(v1)
	end
end

return function(p1)
	-- upvalues: ReactModule (copy), tryRelocate (copy)
	local UseRefResult = ReactModule.useRef(nil)
	
	return ReactModule.useCallback(function(Object)
		-- upvalues: UseRefResult (copy), p1 (copy), tryRelocate (upval)
		if UseRefResult.current ~= nil then
			UseRefResult.current:Disconnect()
			UseRefResult.current = nil
		end
		if Object == nil or not p1 then return end
		for _, Descendant in Object:GetDescendants() do
			tryRelocate(Descendant)
		end
		UseRefResult.current = Object.DescendantAdded:Connect(tryRelocate)
	end, { p1 })
end