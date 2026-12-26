-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local PeopleReactView = script:FindFirstAncestor("PeopleReactView")
local Parent = PeopleReactView.Parent
local ReactModule = require(Parent.React)
local SignalsReactModule = require(Parent.SignalsReact)
local GetScrollingFrameStoreModule = require(PeopleReactView.Stores.GetScrollingFrameStore)

return function(p1)
	-- upvalues: SignalsReactModule (copy), GetScrollingFrameStoreModule (copy), ReactModule (copy)
	local UseSignalStateResult = SignalsReactModule.useSignalState(GetScrollingFrameStoreModule)
	local UseRefResult = ReactModule.useRef(false)
	
	if not UseRefResult.current and p1 then
		UseSignalStateResult.setScrollingFrame(p1)
		UseRefResult.current = true
	end
	ReactModule.useEffect(function()
		-- upvalues: UseSignalStateResult (copy)
		return function()
			-- upvalues: UseSignalStateResult (upval)
			UseSignalStateResult.cleanUp()
		end
	end, { UseSignalStateResult })
	
	return UseSignalStateResult
end