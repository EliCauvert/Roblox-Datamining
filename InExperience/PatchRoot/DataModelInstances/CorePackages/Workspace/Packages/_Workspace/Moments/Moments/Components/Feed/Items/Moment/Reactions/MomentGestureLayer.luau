-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.2ms ]]

local Parent = script:FindFirstAncestor("Moments").Parent
local FoundationModule = require(Parent.Foundation)
local ReactModule = require(Parent.React)
local SignalsReactModule = require(Parent.SignalsReact)
local View = FoundationModule.View
local UseSignalStateFunction = SignalsReactModule.useSignalState
local MomentContextModule = require(script.Parent.Parent.MomentContext)
local UseMomentGesturesModule = require(script.Parent.useMomentGestures)
local UseReactionCommitModule = require(script.Parent.useReactionCommit)

return ReactModule.memo(function(p1)
	-- upvalues: MomentContextModule (copy), UseReactionCommitModule (copy), UseSignalStateFunction (copy), ReactModule (copy), UseMomentGesturesModule (copy), View (copy)
	local UseMomentResult = MomentContextModule.useMoment()
	local Controller = UseMomentResult.controller
	local Store = UseMomentResult.store
	local UseReactionCommitModuleResult = UseReactionCommitModule()
	local UseSignalStateResult = UseSignalStateFunction(Store.getIsModerated)
	local UseSignalStateResult1 = UseSignalStateFunction(Store.getIsScrubbing)
	local UseResult = ReactModule.useCallback(function()
		-- upvalues: Controller (copy)
		if Controller ~= nil then
			Controller.toggle()
		end
	end, { Controller })
	local UseResult1 = ReactModule.useCallback(function(p2)
		-- upvalues: UseReactionCommitModuleResult (copy)
		UseReactionCommitModuleResult("doubleTap", p2, nil)
	end, { UseReactionCommitModuleResult })
	
	return ReactModule.createElement(View, {
		tag = "size-full",
		Active = true,
		BackgroundTransparency = 1,
		ref = UseMomentGesturesModule(not UseSignalStateResult and not UseSignalStateResult1, {
			onSingleTapConfirmed = UseResult,
			onDoubleTap = UseResult1
		}).ref,
		ZIndex = p1.ZIndex
	})
end)