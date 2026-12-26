-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local Parent = script:FindFirstAncestor("Moments").Parent
local MomentsCommonModule = require(Parent.MomentsCommon)
local SharedFlagsModule = require(Parent.SharedFlags)
local SignalsReactModule = require(Parent.SignalsReact)
local GetMomentsCapabilitiesFunction = MomentsCommonModule.Stores.GetMomentsCapabilities
local FFlagMomentsComments = SharedFlagsModule.FFlagMomentsComments
local FFlagMomentsCommentsIxpEnabled = SharedFlagsModule.FFlagMomentsCommentsIxpEnabled
local Frozen = table.freeze({ canRead = true, canWrite = true, canReact = true })

local function useGuacCommentCapabilities()
	-- upvalues: GetMomentsCapabilitiesFunction (copy), SignalsReactModule (copy)
	local MomentsCapabilities = GetMomentsCapabilitiesFunction(false)
	
	return {
		canRead = SignalsReactModule.useSignalState(MomentsCapabilities.getCanReadComments),
		canWrite = SignalsReactModule.useSignalState(MomentsCapabilities.getCanWriteComments),
		canReact = SignalsReactModule.useSignalState(MomentsCapabilities.getCanReactToComments)
	}
end

local function useAllowedCommentCapabilities()
	-- upvalues: Frozen (copy)
	return Frozen
end

return if FFlagMomentsComments or FFlagMomentsCommentsIxpEnabled then useGuacCommentCapabilities else useAllowedCommentCapabilities