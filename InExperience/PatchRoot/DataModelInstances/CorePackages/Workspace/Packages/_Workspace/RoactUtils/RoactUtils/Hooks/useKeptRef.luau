local RoactUtils = script:FindFirstAncestor("RoactUtils")
local ReactModule = require(RoactUtils.Parent.React)
local KeptItemStateModule = require(RoactUtils.KeptItemState)

return function(KeptKey, Callback)
	-- upvalues: ReactModule (copy), KeptItemStateModule (copy)
	local UseContextResult = ReactModule.useContext(KeptItemStateModule.Context)
	local UseStateResult = ReactModule.useState(function()
		-- upvalues: Callback (copy), UseContextResult (copy), KeptKey (copy), KeptItemStateModule (upval)
		local function getInitial()
			-- upvalues: Callback (upval)
			return if typeof(Callback) == "function" then Callback() else Callback
		end
		
		return if UseContextResult == nil or KeptKey == nil then {
			ref = {
				current = if typeof(Callback) == "function" then Callback() else Callback
			}
		} else {
			ref = KeptItemStateModule.getSlot(UseContextResult, KeptKey, getInitial),
			keptKey = KeptKey
		}
	end)
	ReactModule.useLayoutEffect(function()
		-- upvalues: UseStateResult (copy), UseContextResult (copy), KeptItemStateModule (upval)
		local KeptKey = UseStateResult.keptKey
		
		if UseContextResult == nil or KeptKey == nil then
			return nil
		end
		if UseContextResult.slots[KeptKey] == nil and not UseContextResult.disposed then
			UseContextResult.slots[KeptKey] = UseStateResult.ref
		end
		return function()
			-- upvalues: KeptItemStateModule (upval), UseContextResult (copy), KeptKey (copy), UseStateResult (upval)
			if not KeptItemStateModule.isRecycleUnmount(UseContextResult) and UseContextResult.slots[KeptKey] == UseStateResult.ref then
				UseContextResult.slots[KeptKey] = nil
			end
		end
	end, { UseContextResult, UseStateResult })
	
	return UseStateResult.ref
end