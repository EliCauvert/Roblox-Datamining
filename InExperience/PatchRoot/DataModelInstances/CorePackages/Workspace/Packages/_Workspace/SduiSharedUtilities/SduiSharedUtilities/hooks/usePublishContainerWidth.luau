-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.9ms ]]

local Parent = script:FindFirstAncestor("SduiSharedUtilities").Parent
local ReactModule = require(Parent.React)
local GetSduiClientPageScopeFunction = require(Parent.SduiCoreSystem).getSduiClientPageScope

return function(p1, Callback)
	-- upvalues: ReactModule (copy), GetSduiClientPageScopeFunction (copy)
	local UseRefResult = ReactModule.useRef(nil)
	
	return ReactModule.useCallback(function(Frame)
		-- upvalues: Callback (copy), UseRefResult (copy), GetSduiClientPageScopeFunction (upval), p1 (copy)
		if Callback then
			Callback(Frame)
		end
		if UseRefResult.current then
			UseRefResult.current:Disconnect()
			UseRefResult.current = nil
		end
		if Frame then
			local SduiClientPageScope = GetSduiClientPageScopeFunction(p1)
			local X = nil
			
			local function publishWidth() --[[ Line: 32 | Recovered 1 call inlined by the compiler ]]
				-- upvalues: Frame (copy), X (ref), SduiClientPageScope (copy)
				local X1 = Frame.AbsoluteSize.X
				
				if X1 ~= X then
					X = X1
					SduiClientPageScope.set("containerWidth", X1)
				end
			end
			
			
			
			publishWidth()
			UseRefResult.current = Frame:GetPropertyChangedSignal("AbsoluteSize"):Connect(publishWidth)
		end
	end, { p1, Callback })
end