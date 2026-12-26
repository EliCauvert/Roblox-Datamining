-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.5ms ]]

local ReactModule = require(script:FindFirstAncestor("FocusNavigationUtils").Parent.React)
local GetFirstFocusableDescendantModule = require(script.Parent.getFirstFocusableDescendant)

local function safeDisconnect(Connection) --[[ Line: 6 | Recovered 5 calls inlined by the compiler ]]
	if Connection then
		Connection:Disconnect()
	end
end

return function(p1)
	-- upvalues: ReactModule (copy), GetFirstFocusableDescendantModule (copy), safeDisconnect (copy)
	local UseRefResult = ReactModule.useRef(nil)
	ReactModule.useEffect(function()
		-- upvalues: GetFirstFocusableDescendantModule (upval), UseRefResult (copy), p1 (copy), safeDisconnect (upval)
		local Connection = nil
		local DescendantAddedConnection = nil
		local AncestryChangedConnection = nil
		
		local function updateFirstFocusable(p2)
			-- upvalues: Connection (ref), AncestryChangedConnection (ref), GetFirstFocusableDescendantModule (upval), updateFirstFocusable (copy), UseRefResult (upval), safeDisconnect (upval)
			local Connection1 = Connection
			safeDisconnect(Connection1)
			local Connection2 = AncestryChangedConnection
			safeDisconnect(Connection2)
			local FirstFocusableDescendantModule = GetFirstFocusableDescendantModule(p2)
			
			if FirstFocusableDescendantModule then
				Connection = FirstFocusableDescendantModule:GetPropertyChangedSignal("Selectable"):Connect(function()
					-- upvalues: updateFirstFocusable (upval), p2 (copy)
					updateFirstFocusable(p2)
				end)
				AncestryChangedConnection = FirstFocusableDescendantModule.AncestryChanged:Connect(function()
					-- upvalues: updateFirstFocusable (upval), p2 (copy)
					updateFirstFocusable(p2)
				end)
			end
			UseRefResult.current = FirstFocusableDescendantModule
		end
		
		if p1 then
			updateFirstFocusable(p1)
			DescendantAddedConnection = p1.DescendantAdded:Connect(function()
				-- upvalues: updateFirstFocusable (copy), p1 (upval)
				updateFirstFocusable(p1)
			end)
		else
			UseRefResult.current = nil
		end
		return function()
			-- upvalues: Connection (ref), DescendantAddedConnection (ref), AncestryChangedConnection (ref), safeDisconnect (upval)
			local Connection1 = Connection
			safeDisconnect(Connection1)
			local Connection2 = DescendantAddedConnection
			safeDisconnect(Connection2)
			local Connection3 = AncestryChangedConnection
			safeDisconnect(Connection3)
		end
	end, { p1 })
	
	return UseRefResult
end