local ReactModule = require(script:FindFirstAncestor("AppChat").Parent.React)
local AssetCardOpenActionContextModule = require(script.Parent.AssetCardOpenActionContext)

return function(Current)
	-- upvalues: ReactModule (copy), AssetCardOpenActionContextModule (copy)
	local UseContextResult = ReactModule.useContext(AssetCardOpenActionContextModule)
	ReactModule.useEffect(function()
		-- upvalues: UseContextResult (copy), Current (copy)
		if UseContextResult == nil then
			return nil
		else
			UseContextResult.current = Current
			
			return function()
				-- upvalues: UseContextResult (upval)
				UseContextResult.current = nil
			end
		end
	end, { UseContextResult, Current })
end