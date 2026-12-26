-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.4ms ]]

local Parent = script:FindFirstAncestor("GameJoinCard").Parent
local ReactModule = require(Parent.React)
local SignalsModule = require(Parent.Signals)
local SignalsReactModule = require(Parent.SignalsReact)
local DataHydrationModule = require(Parent.DataHydration)
local FFlagJoinabilityCTARefactor = require(Parent.SharedFlags).FFlagJoinabilityCTARefactor
local ProfileCTAStore = DataHydrationModule.Profile.ProfileCTAStore
local DataStatus = DataHydrationModule.DataStatus
local UseSignalStateFunction = SignalsReactModule.useSignalState
local CreateComputedFunction = SignalsModule.createComputed
local Computed = CreateComputedFunction(function()
	return nil
end)
local Computed1 = CreateComputedFunction(function()
	-- upvalues: DataStatus (copy)
	return DataStatus.NotReady
end)

return function(UserId, Enabled, p1)
	-- upvalues: ReactModule (copy), FFlagJoinabilityCTARefactor (copy), ProfileCTAStore (copy), UseSignalStateFunction (copy), Computed (copy), Computed1 (copy)
	local IsEnabled = Enabled == true
	local UseRefResult = ReactModule.useRef(nil)
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: FFlagJoinabilityCTARefactor (upval), UserId (copy), IsEnabled (copy), ProfileCTAStore (upval)
		if FFlagJoinabilityCTARefactor and UserId ~= "" and IsEnabled then
			local GetJoinUserActionsFunction = ProfileCTAStore.get().getJoinUserActions
			
			if GetJoinUserActionsFunction then
				return GetJoinUserActionsFunction(UserId, true)
			end
		end
		return nil
	end, { UserId, IsEnabled, p1 })
	
	if UseMemoResult then
		UseRefResult.current = { userId = UserId, result = UseMemoResult }
	end
	local Current = UseRefResult.current
	local UseMemoResult1 = UseMemoResult
	
	if UseMemoResult1 == nil and Current and Current.userId == UserId then
		UseMemoResult1 = Current.result
	end
	return UseSignalStateFunction(if UseMemoResult1 then UseMemoResult1.data else Computed), (UseSignalStateFunction(if UseMemoResult1 then UseMemoResult1.status else Computed1))
end