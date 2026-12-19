local Parent = script:FindFirstAncestor("PageRuntime").Parent
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local SignalsReactModule = require(Parent.SignalsReact)

return {
	usePage = function(p1, p2)
		-- upvalues: SignalsReactModule (copy), TypedReactModule (copy)
		local UseSignalStateResult = SignalsReactModule.useSignalState(p1.uiStatus)
		local UseSignalStateResult1 = SignalsReactModule.useSignalState(p1.data)
		TypedReactModule.useEffect(function()
			-- upvalues: p1 (copy), p2 (copy)
			p1.markMounted(p2)
		end, { p1, p2 })
		
		return {
			uiStatus = UseSignalStateResult,
			data = UseSignalStateResult1
		}
	end
}