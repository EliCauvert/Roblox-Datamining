-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.4ms ]]

local PolicyService = game:GetService("PolicyService")
local Players = game:GetService("Players")
local Parent = script.Parent.Parent
local PromiseModule = require(Parent.Parent.Promise)
local LoggerModule = require(Parent.Logger)

return function(p1)
	-- upvalues: PolicyService (copy), Players (copy), PromiseModule (copy), LoggerModule (copy)
	local p2 = p1 or {}
	p2.PolicyService = p2.PolicyService or PolicyService
	p2.PlayersService = p2.PlayersService or Players
	assert(p2.PolicyService, "expected dependencies.PolicyService")
	assert(p2.PlayersService, "expected dependencies.PlayersService")
	local PolicyService1 = p2.PolicyService
	local PlayersService = p2.PlayersService
	
	return function()
		-- upvalues: PromiseModule (upval), PlayersService (copy), PolicyService1 (copy), LoggerModule (upval)
		return {
			read = function()
				return nil
			end,
			onPolicyChanged = function(Callback)
				-- upvalues: PromiseModule (upval), PlayersService (upval), PolicyService1 (upval), LoggerModule (upval)
				local BindableEvent = Instance.new("BindableEvent")
				local EventConnection = BindableEvent.Event:Connect(Callback)
				PromiseModule.new(function(Callback1: (any) -> (), Callback: (any) -> ())
					-- upvalues: PlayersService (upval), PolicyService1 (upval)
					local LocalPlayer = PlayersService.LocalPlayer
					
					if not LocalPlayer then
						Callback("LocalPlayer not found")
						
						return
					end
					local Success, Result = pcall(function()
						-- upvalues: PolicyService1 (upval), LocalPlayer (copy)
						return PolicyService1:GetPolicyInfoForPlayerAsync(LocalPlayer)
					end)
					
					if not Success then
						Callback("GetPolicyInfoForPlayerAsync had an error when calling")
						
						return
					end
					if Result then
						Callback1(Result)
					else
						Callback("GetPolicyInfoForPlayerAsync return nil value")
					end
				end):andThen(function(Result)
					-- upvalues: BindableEvent (copy)
					BindableEvent:Fire(Result)
				end):catch(function(Err)
					-- upvalues: LoggerModule (upval)
					LoggerModule:warning("Could not fetch from PolicyService due to error: {}", Err)
				end)
				
				return EventConnection
			end
		}
	end
end