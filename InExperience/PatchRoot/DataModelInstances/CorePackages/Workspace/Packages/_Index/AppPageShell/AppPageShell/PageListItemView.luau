local AppPageShell = script:FindFirstAncestor("AppPageShell")
local Parent = AppPageShell.Parent
local FoundationModule = require(Parent.Foundation)
local ReactModule = require(Parent.React)
local _ = require(AppPageShell.PageTypes)
local View = FoundationModule.View

local function _(Ref, ZIndex)
	-- upvalues: ReactModule (copy)
	ReactModule.useLayoutEffect(function()
		-- upvalues: Ref (copy), ZIndex (copy)
		local Current = Ref.current
		
		if ZIndex == nil or Current == nil then
			return nil
		else
			local Parent = nil
			local Connection = nil
			
			local function follow()
				-- upvalues: Current (copy), Parent (ref), Connection (ref), ZIndex (upval)
				local Parent1 = Current.Parent
				
				if Parent1 == Parent then return end
				if Connection then
					Connection:Disconnect()
					Connection = nil
				end
				Parent = if Parent1 == nil or not Parent1:IsA("GuiObject") then nil else Parent1
				local Object = Parent
				
				if Object ~= nil then
					Object.ZIndex = ZIndex
					Connection = Object:GetPropertyChangedSignal("ZIndex"):Connect(function()
						-- upvalues: Object (copy), ZIndex (upval)
						if Object.ZIndex == 1 then
							Object.ZIndex = ZIndex
						end
					end)
					
					return
				end
			end
			
			follow()
			local AncestryChangedConnection = Current.AncestryChanged:Connect(follow)
			
			return function()
				-- upvalues: AncestryChangedConnection (copy), Connection (ref)
				AncestryChangedConnection:Disconnect()
				
				if Connection then
					Connection:Disconnect()
				end
			end
		end
	end, { Ref, ZIndex })
end

return ReactModule.memo(function(p1)
	-- upvalues: ReactModule (copy), View (copy)
	local UseRefResult = ReactModule.useRef(nil)
	local ZIndex = p1.zIndex
	ReactModule.useLayoutEffect(function()
		-- upvalues: UseRefResult (copy), ZIndex (copy)
		local Current = UseRefResult.current
		
		if ZIndex == nil or Current == nil then
			return nil
		else
			local Parent = nil
			local Connection = nil
			
			local function follow()
				-- upvalues: Current (copy), Parent (ref), Connection (ref), ZIndex (upval)
				local Parent1 = Current.Parent
				
				if Parent1 == Parent then return end
				if Connection then
					Connection:Disconnect()
					Connection = nil
				end
				Parent = if Parent1 == nil or not Parent1:IsA("GuiObject") then nil else Parent1
				local Object = Parent
				
				if Object ~= nil then
					Object.ZIndex = ZIndex
					Connection = Object:GetPropertyChangedSignal("ZIndex"):Connect(function()
						-- upvalues: Object (copy), ZIndex (upval)
						if Object.ZIndex == 1 then
							Object.ZIndex = ZIndex
						end
					end)
					
					return
				end
			end
			
			follow()
			local AncestryChangedConnection = Current.AncestryChanged:Connect(follow)
			
			return function()
				-- upvalues: AncestryChangedConnection (copy), Connection (ref)
				AncestryChangedConnection:Disconnect()
				
				if Connection then
					Connection:Disconnect()
				end
			end
		end
	end, { UseRefResult, ZIndex })
	local PaddingTop = p1.paddingTop
	
	return ReactModule.createElement(View, {
		tag = "size-full-0 auto-y",
		padding = ReactModule.useMemo(function()
			-- upvalues: PaddingTop (copy)
			return if PaddingTop == nil or PaddingTop <= 0 then nil else table.freeze({ top = UDim.new(0, PaddingTop) })
		end, { PaddingTop }),
		ref = UseRefResult
	}, {
		Content = ReactModule.createElement(View, { tag = `size-full-0 auto-y {p1.tag or ""}` }, { [p1.itemKey] = p1.render() })
	})
end)