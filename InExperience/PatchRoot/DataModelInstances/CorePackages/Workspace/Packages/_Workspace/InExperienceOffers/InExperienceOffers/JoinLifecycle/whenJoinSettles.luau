-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.9ms ]]

local Players = game:GetService("Players")
local InExperienceOffers = script:FindFirstAncestor("InExperienceOffers")
local FIntOffersPrefetchOnGameJoinFallbackDelayMsModule: number = require(InExperienceOffers.Flags.FIntOffersPrefetchOnGameJoinFallbackDelayMs)
local ScheduleFallbackModule = require(script.Parent.scheduleFallback)
local OffersDebugLoggerModule = require(InExperienceOffers.Internal.OffersDebugLogger)
local FIntOffersPrefetchOnGameJoinFallbackDelayMsModuleRatio = FIntOffersPrefetchOnGameJoinFallbackDelayMsModule / 1000

return function(Callback)
	-- upvalues: OffersDebugLoggerModule (copy), Players (copy), FIntOffersPrefetchOnGameJoinFallbackDelayMsModuleRatio (copy), ScheduleFallbackModule (copy)
	local Flag = false
	
	local function fire(p1)
		-- upvalues: Flag (ref), OffersDebugLoggerModule (upval), Callback (copy)
		if not Flag then
			Flag = true
			OffersDebugLoggerModule.logLazy(function(): string
				-- upvalues: p1 (copy)
				return "whenJoinSettles: settled path=" .. p1
			end)
			Callback(p1)
		end
	end
	
	task.spawn(function()
		-- upvalues: Players (upval), Flag (ref), OffersDebugLoggerModule (upval), Callback (copy)
		xpcall(function()
			-- upvalues: Players (upval), Flag (upval), OffersDebugLoggerModule (upval), Callback (upval)
			while not Players.LocalPlayer do
				Players:GetPropertyChangedSignal("LocalPlayer"):Wait()
				
				if Flag then return end
			end
			local LocalPlayer = Players.LocalPlayer
			assert(LocalPlayer ~= nil, "LocalPlayer must be non-nil after the wait loop")
			
			if LocalPlayer.Character and LocalPlayer:HasAppearanceLoaded() then
				if not Flag then
					Flag = true
					local Str = "primary"
					OffersDebugLoggerModule.logLazy(function(): string
						-- upvalues: Str (copy)
						return "whenJoinSettles: settled path=" .. Str
					end)
					Callback("primary")
					
					return
				end
			elseif not Flag then
				LocalPlayer.CharacterAppearanceLoaded:Once(function()
					-- upvalues: Flag (upval), OffersDebugLoggerModule (upval), Callback (upval)
					if not Flag then
						Flag = true
						local Str = "primary"
						OffersDebugLoggerModule.logLazy(function(): string
							-- upvalues: Str (copy)
							return "whenJoinSettles: settled path=" .. Str
						end)
						Callback("primary")
					end
				end)
			end
		end, function(Err)
			warn("[InExperienceOffers] whenJoinSettles path 1 errored: " .. tostring(Err))
		end)
	end)
	OffersDebugLoggerModule.logLazy(function(): string
		-- upvalues: FIntOffersPrefetchOnGameJoinFallbackDelayMsModuleRatio (upval)
		return "whenJoinSettles: scheduled fallback delaySeconds=" .. FIntOffersPrefetchOnGameJoinFallbackDelayMsModuleRatio
	end)
	ScheduleFallbackModule(FIntOffersPrefetchOnGameJoinFallbackDelayMsModuleRatio, function()
		-- upvalues: Flag (ref), OffersDebugLoggerModule (upval), Callback (copy)
		if not Flag then
			Flag = true
			local Str = "fallback"
			OffersDebugLoggerModule.logLazy(function(): string
				-- upvalues: Str (copy)
				return "whenJoinSettles: settled path=" .. Str
			end)
			Callback("fallback")
		end
	end)
end