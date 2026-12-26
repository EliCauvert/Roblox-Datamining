-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local PurchasePrompt = script:FindFirstAncestor("PurchasePrompt")
local NetworkModule = require(PurchasePrompt.Services.Network)
local VIPServerRenamedModule = require(PurchasePrompt.Actions.VIPServerRenamed)
local ThunkModule = require(PurchasePrompt.Thunk)
local _ = require(PurchasePrompt.types)
local UpdateVIPServerConfigurationModule = require(PurchasePrompt.Network.updateVIPServerConfiguration)
local List = { NetworkModule }

return function(p1)
	-- upvalues: ThunkModule (copy), List (copy), UpdateVIPServerConfigurationModule (copy), NetworkModule (copy), VIPServerRenamedModule (copy)
	return ThunkModule.new(script.Name, List, function(p2, p3)
		-- upvalues: UpdateVIPServerConfigurationModule (upval), NetworkModule (upval), p1 (copy), VIPServerRenamedModule (upval)
		return UpdateVIPServerConfigurationModule(p3[NetworkModule], p2:getState().promptRequest.vipServerId, p1):andThen(function(Result)
			-- upvalues: p2 (copy), VIPServerRenamedModule (upval)
			if Result ~= nil then
				p2:dispatch(VIPServerRenamedModule(Result))
			end
		end)
	end)
end