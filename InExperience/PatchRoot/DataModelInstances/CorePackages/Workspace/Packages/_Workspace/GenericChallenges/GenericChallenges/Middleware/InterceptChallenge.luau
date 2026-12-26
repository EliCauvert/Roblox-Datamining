-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local RenderChallengeModule = require(script.Parent.RenderChallenge)
local _ = require(script.Parent.InitializeHybridCallback)
local Parent = script:FindFirstAncestor("GenericChallenges").Parent
local PromiseModule = require(Parent.Promise)
local _ = require(Parent.LuauPolyfill)

return function(p1)
	-- upvalues: PromiseModule (copy), RenderChallengeModule (copy)
	return PromiseModule.new(function(Resolve, Reject)
		-- upvalues: RenderChallengeModule (upval), p1 (copy)
		RenderChallengeModule({
			title = p1.title,
			rawResponseHeaders = p1.rawResponseHeaders,
			retryRequestCallback = p1.retryRequestCallback,
			challengeErrorCallback = p1.challengeErrorCallback,
			resolve = Resolve,
			reject = Reject
		})
	end)
end