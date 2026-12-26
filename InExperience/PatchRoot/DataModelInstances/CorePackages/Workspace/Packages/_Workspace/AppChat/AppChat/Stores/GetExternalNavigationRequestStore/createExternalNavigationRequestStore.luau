-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local Parent = script:FindFirstAncestor("AppChat").Parent
local _ = require(Parent.Signals)
local CreateSessionScopedSignalFunction = require(Parent.SignalsUtils).createSessionScopedSignal
local Config = {
	screen = nil,
	params = nil,
	requestId = 0,
	completedRequestId = 0
}

return function()
	-- upvalues: CreateSessionScopedSignalFunction (copy), Config (copy)
	local SessionScopedSignal, SessionScopedSignal2 = CreateSessionScopedSignalFunction(Config)
	
	return {
		getRequest = SessionScopedSignal,
		navigateIntoChat = function(p1, p2)
			-- upvalues: SessionScopedSignal (copy), SessionScopedSignal2 (copy)
			local SessionScopedSignalResult = SessionScopedSignal(false)
			SessionScopedSignal2({
				screen = if p1 == nil then SessionScopedSignalResult.screen else p1,
				params = if p2 == nil then SessionScopedSignalResult.params else p2,
				requestId = SessionScopedSignalResult.requestId + 1,
				completedRequestId = SessionScopedSignalResult.completedRequestId
			})
		end,
		completeExternalNavigation = function(CompletedRequestId)
			-- upvalues: SessionScopedSignal (copy), SessionScopedSignal2 (copy)
			local SessionScopedSignalResult = SessionScopedSignal(false)
			SessionScopedSignal2({
				screen = SessionScopedSignalResult.screen,
				params = SessionScopedSignalResult.params,
				requestId = SessionScopedSignalResult.requestId,
				completedRequestId = CompletedRequestId
			})
		end,
		reset = function()
			-- upvalues: SessionScopedSignal2 (copy), Config (upval)
			SessionScopedSignal2(Config)
		end
	}
end