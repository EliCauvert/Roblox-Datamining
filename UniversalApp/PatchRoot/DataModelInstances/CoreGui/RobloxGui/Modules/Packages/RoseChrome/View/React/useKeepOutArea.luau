local TypedReactModule = require(script:FindFirstAncestor("RoseChrome").Parent.TypedReact.TypedReact)

return function(p1, p2)
	-- upvalues: TypedReactModule (copy)
	local UseRefResult = TypedReactModule.useRef(nil)
	TypedReactModule.useEffect(function()
		-- upvalues: UseRefResult (copy), p2 (copy), p1 (copy)
		local Current = UseRefResult.current
		
		if Current == nil then
			return nil
		else
			local function report()
				-- upvalues: p2 (upval), p1 (upval), Current (copy)
				p2.reportKeepOutArea(p1, Current.AbsolutePosition, Current.AbsoluteSize)
			end
			
			p2.reportKeepOutArea(p1, Current.AbsolutePosition, Current.AbsoluteSize)
			local Connection = Current:GetPropertyChangedSignal("AbsolutePosition"):Connect(report)
			local Connection1 = Current:GetPropertyChangedSignal("AbsoluteSize"):Connect(report)
			
			return function()
				-- upvalues: Connection (copy), Connection1 (copy), p2 (upval), p1 (upval)
				Connection:Disconnect()
				Connection1:Disconnect()
				p2.removeKeepOutArea(p1)
			end
		end
	end, { p1, p2 })
	
	return UseRefResult
end