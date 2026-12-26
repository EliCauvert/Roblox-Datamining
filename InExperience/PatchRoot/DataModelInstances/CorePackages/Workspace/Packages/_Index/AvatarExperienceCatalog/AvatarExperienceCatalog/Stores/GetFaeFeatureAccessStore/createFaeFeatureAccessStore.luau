-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.5ms ]]

local AvatarExperienceCatalog = script:FindFirstAncestor("AvatarExperienceCatalog")
local Parent = AvatarExperienceCatalog.Parent
local SignalsModule = require(Parent.Signals)
local PromiseModule = require(Parent.Promise)
local _ = require(Parent.LuauPolyfill)
local GetFaeStatusFunction = require(AvatarExperienceCatalog.Api.GetFaeStatus.getFaeStatus).getFaeStatus

return function()
	-- upvalues: SignalsModule (copy), GetFaeStatusFunction (copy), PromiseModule (copy)
	local Signal, Signal2 = SignalsModule.createSignal(false)
	local Signal1, Signal2_1 = SignalsModule.createSignal(false)
	local Idle, Idle2 = SignalsModule.createSignal("idle")
	
	return {
		getCanClaimFaeItem = Signal,
		getShowFaeUpsell = Signal1,
		getFetchStatus = Idle,
		fetch = function(p1)
			-- upvalues: Idle2 (copy), GetFaeStatusFunction (upval), PromiseModule (upval), Signal2 (copy), Signal2_1 (copy)
			Idle2("pending")
			local FaeStatus, _ = GetFaeStatusFunction(p1)
			
			return PromiseModule.resolve(FaeStatus):andThen(function(Result)
				-- upvalues: PromiseModule (upval), Signal2 (upval), Signal2_1 (upval), Idle2 (upval)
				if not Result then
					return PromiseModule.reject()
				end
				local IsGranted = false
				local IsGranted1 = false
				
				for _, Feature in Result.features do
					if Feature.featureName == "AllowFaeItemToBeClaimed" then
						IsGranted = Feature.access == "Granted"
					elseif Feature.featureName == "ShowFaeUpsellInMarketplace" then
						IsGranted1 = Feature.access == "Granted"
					end
				end
				Signal2(IsGranted)
				Signal2_1(IsGranted1)
				Idle2("success")
				
				return PromiseModule.resolve()
			end):catch(function(Err)
				-- upvalues: Idle2 (upval), PromiseModule (upval)
				Idle2("idle")
				
				return PromiseModule.reject(Err)
			end)
		end,
		reset = function()
			-- upvalues: Signal2 (copy), Signal2_1 (copy), Idle2 (copy)
			Signal2(false)
			Signal2_1(false)
			Idle2("idle")
		end
	}
end