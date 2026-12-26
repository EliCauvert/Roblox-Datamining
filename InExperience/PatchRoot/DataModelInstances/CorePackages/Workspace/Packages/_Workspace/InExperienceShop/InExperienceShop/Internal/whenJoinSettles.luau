-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.9ms ]]

local Players = game:GetService("Players")
local FIntShopFetchOnGameJoinFallbackDelayMsModule: number = require(script:FindFirstAncestor("InExperienceShop").Flags.FIntShopFetchOnGameJoinFallbackDelayMs)
local ScheduleFallbackModule = require(script.Parent.scheduleFallback)
local ShopDebugLoggerModule = require(script.Parent.ShopDebugLogger)
local FIntShopFetchOnGameJoinFallbackDelayMsModuleRatio = FIntShopFetchOnGameJoinFallbackDelayMsModule / 1000

return function(Callback)
	-- upvalues: ShopDebugLoggerModule (copy), Players (copy), FIntShopFetchOnGameJoinFallbackDelayMsModuleRatio (copy), ScheduleFallbackModule (copy)
	local Flag = false
	
	local function fire(p1)
		-- upvalues: Flag (ref), ShopDebugLoggerModule (upval), Callback (copy)
		if not Flag then
			Flag = true
			ShopDebugLoggerModule.logLazy(function(): string
				-- upvalues: p1 (copy)
				return "whenJoinSettles: settled path=" .. p1
			end)
			Callback(p1)
		end
	end
	
	task.spawn(function()
		-- upvalues: Players (upval), Flag (ref), ShopDebugLoggerModule (upval), Callback (copy)
		xpcall(function()
			-- upvalues: Players (upval), Flag (upval), ShopDebugLoggerModule (upval), Callback (upval)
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
					ShopDebugLoggerModule.logLazy(function(): string
						-- upvalues: Str (copy)
						return "whenJoinSettles: settled path=" .. Str
					end)
					Callback("primary")
					
					return
				end
			elseif not Flag then
				LocalPlayer.CharacterAppearanceLoaded:Once(function()
					-- upvalues: Flag (upval), ShopDebugLoggerModule (upval), Callback (upval)
					if not Flag then
						Flag = true
						local Str = "primary"
						ShopDebugLoggerModule.logLazy(function(): string
							-- upvalues: Str (copy)
							return "whenJoinSettles: settled path=" .. Str
						end)
						Callback("primary")
					end
				end)
			end
		end, function(Err)
			warn("[InExperienceShop] whenJoinSettles path 1 errored: " .. tostring(Err))
		end)
	end)
	ShopDebugLoggerModule.logLazy(function(): string
		-- upvalues: FIntShopFetchOnGameJoinFallbackDelayMsModuleRatio (upval)
		return "whenJoinSettles: scheduled fallback delaySeconds=" .. FIntShopFetchOnGameJoinFallbackDelayMsModuleRatio
	end)
	ScheduleFallbackModule(FIntShopFetchOnGameJoinFallbackDelayMsModuleRatio, function()
		-- upvalues: Flag (ref), ShopDebugLoggerModule (upval), Callback (copy)
		if not Flag then
			Flag = true
			local Str = "fallback"
			ShopDebugLoggerModule.logLazy(function(): string
				-- upvalues: Str (copy)
				return "whenJoinSettles: settled path=" .. Str
			end)
			Callback("fallback")
		end
	end)
end