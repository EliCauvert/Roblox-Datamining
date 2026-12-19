local Parent = script:FindFirstAncestor("AppChromeContributions").Parent
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local SignalsReactModule = require(Parent.SignalsReact)

return function(p1)
	-- upvalues: Parent (copy), SignalsReactModule (copy), TypedReactModule (copy)
	local ReactResult = require(Parent.FoundationChrome.Components.StudioCta).react()
	
	return TypedReactModule.memo(function(_)
		-- upvalues: SignalsReactModule (upval), p1 (copy), TypedReactModule (upval), ReactResult (copy)
		local UseSignalStateResult = SignalsReactModule.useSignalState(p1)
		
		return if UseSignalStateResult == nil then nil else TypedReactModule.createElement(ReactResult, { viewModel = UseSignalStateResult })
	end)
end