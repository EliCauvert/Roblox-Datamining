-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.2ms ]]

local ProgressLoading = script:FindFirstAncestor("ProgressLoading")
local Parent = ProgressLoading.Parent
local EngineFeatureEnableDeferredAssetManagerServiceModule = require(ProgressLoading.Flags.EngineFeatureEnableDeferredAssetManagerService)
local DeferredAssetManagerService = if EngineFeatureEnableDeferredAssetManagerServiceModule then game:GetService("DeferredAssetManagerService") else nil
local SignalsModule = require(Parent.Signals)

return function(p1)
	-- upvalues: DeferredAssetManagerService (copy), EngineFeatureEnableDeferredAssetManagerServiceModule (copy), SignalsModule (copy)
	local p2 = p1 or DeferredAssetManagerService
	
	if EngineFeatureEnableDeferredAssetManagerServiceModule or p1 ~= nil then
		local Signal, Signal2 = SignalsModule.createSignal((p2:GetPrefetchDownloadStatus()))
		local PrefetchDownloadStatusChangedConnection = p2.PrefetchDownloadStatusChanged:Connect(function(Status)
			-- upvalues: Signal2 (copy)
			Signal2(Status)
		end)
		local Signal1, Signal2_1 = SignalsModule.createSignal(p2.PregameLoadingScreenOnly)
		local Connection = p2:GetPropertyChangedSignal("PregameLoadingScreenOnly"):Connect(function()
			-- upvalues: Signal2_1 (copy), p2 (copy)
			Signal2_1(p2.PregameLoadingScreenOnly)
		end)
		
		return {
			getDownloadStatus = Signal,
			getPregameLoadingScreenOnly = Signal1,
			cleanUp = function()
				-- upvalues: PrefetchDownloadStatusChangedConnection (copy), Connection (copy)
				PrefetchDownloadStatusChangedConnection:Disconnect()
				Connection:Disconnect()
			end
		}
	else
		return {
			getDownloadStatus = function() end,
			getPregameLoadingScreenOnly = function(): boolean
				return false
			end,
			cleanUp = function() end
		}
	end
end