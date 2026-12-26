-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.6ms ]]

local ReactModule = require(script:FindFirstAncestor("GenericChallenges").Parent.React)
local DeniedChallengeModule = require(script.Parent.DeniedChallenge)
local DeniedMetadataModule = require(script.Parent.DeniedMetadata)
local DismissDefaultLoadingGuiModule = require(script.Parent.Parent.Common.dismissDefaultLoadingGui)
local MountNativeChallengeModule = require(script.Parent.Parent.Common.mountNativeChallenge)

local function shouldShutdownOnTeardown(p1): boolean --[[ Line: 28 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: DeniedMetadataModule (copy)
	return p1.prompt == DeniedMetadataModule.DeniedPrompt.WasmGameJoinRedirect
end

local function shouldUseOpaqueBackdrop(p1): boolean --[[ Line: 34 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: DeniedMetadataModule (copy)
	return p1.prompt == DeniedMetadataModule.DeniedPrompt.WasmGameJoinRedirect
end

return function(p1)
	-- upvalues: DeniedMetadataModule (copy), MountNativeChallengeModule (copy), ReactModule (copy), DeniedChallengeModule (copy), DismissDefaultLoadingGuiModule (copy), shouldShutdownOnTeardown (copy), shouldUseOpaqueBackdrop (copy)
	local ShouldShutdownOnTeardown: boolean = shouldShutdownOnTeardown(p1)
	MountNativeChallengeModule({
		challengeId = p1.challengeId,
		shutdownOnTeardown = ShouldShutdownOnTeardown,
		mount = p1.mount,
		render = function(Callback)
			-- upvalues: ReactModule (upval), DeniedChallengeModule (upval), p1 (copy), DeniedMetadataModule (upval), DismissDefaultLoadingGuiModule (upval), ShouldShutdownOnTeardown (copy), shouldUseOpaqueBackdrop (upval)
			return ReactModule.createElement(DeniedChallengeModule, {
				challengeId = p1.challengeId,
				reason = p1.reason,
				prompt = p1.prompt,
				opaqueBackdrop = shouldUseOpaqueBackdrop(p1),
				logging = p1.logging,
				onChallengeLoaded = function(p2)
					-- upvalues: p1 (upval), DismissDefaultLoadingGuiModule (upval)
					if p1.onChallengeLoaded then
						p1.onChallengeLoaded(p2)
					end
					if p2 then
						DismissDefaultLoadingGuiModule(p1.replicatedFirst)
					end
				end,
				onChallengeAbandoned = function()
					-- upvalues: p1 (upval), ShouldShutdownOnTeardown (upval), Callback (copy)
					if p1.onChallengeAbandoned and not ShouldShutdownOnTeardown then
						p1.onChallengeAbandoned()
					end
					Callback()
				end
			})
		end
	})
end