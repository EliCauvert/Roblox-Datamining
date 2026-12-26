-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.5ms ]]

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local ReactModule = require(Parent.React)
local ReactIsModule = require(Parent.ReactIs)
local ContentProvider = require(Foundation.Utility.Wrappers).Services.ContentProvider
local _ = require(Foundation.Components.Types)

local function isFinalAssetFetchStatus(AssetFetchStatus): boolean --[[ Line: 21 | Recovered 2 calls inlined by the compiler ]]
	return AssetFetchStatus == Enum.AssetFetchStatus.Success or (AssetFetchStatus == Enum.AssetFetchStatus.Failure or AssetFetchStatus == Enum.AssetFetchStatus.TimedOut)
end

local function attachOnLoaded(ContentId, Callback: (any) -> ())
	-- upvalues: ContentProvider (copy), isFinalAssetFetchStatus (copy)
	if ContentId == nil then return end
	local AssetFetchStatus = ContentProvider:GetAssetFetchStatus(ContentId)
	
	if isFinalAssetFetchStatus(AssetFetchStatus) then
		Callback(AssetFetchStatus)
	else
		return ContentProvider:GetAssetFetchStatusChangedSignal(ContentId):Connect(function(AssetFetchStatus)
			-- upvalues: Callback (copy), isFinalAssetFetchStatus (upval)
			if isFinalAssetFetchStatus(AssetFetchStatus) then
				Callback(AssetFetchStatus)
			end
		end)
	end
end

return function(p1, Callback)
	-- upvalues: ReactModule (copy), ReactIsModule (copy), attachOnLoaded (copy)
	ReactModule.useEffect(function()
		-- upvalues: Callback (copy), ReactIsModule (upval), p1 (copy), attachOnLoaded (upval), ReactModule (upval)
		if not Callback then return end
		local Connection = nil
		
		local function disconnectConnection() --[[ Line: 55 | Recovered 3 calls inlined by the compiler ]]
			-- upvalues: Connection (ref)
			if Connection then
				Connection:Disconnect()
				Connection = nil
			end
		end
		
		local function handleFinalStatus(p2)
			-- upvalues: Connection (ref), Callback (upval), disconnectConnection (copy)
			disconnectConnection()
			Callback(p2)
		end
		
		if ReactIsModule.isBinding(p1) then
			Connection = attachOnLoaded(p1:getValue(), handleFinalStatus)
			local SubscribeToBindingResult = ReactModule.__subscribeToBinding(p1, function(p2)
				-- upvalues: Connection (ref), attachOnLoaded (upval), handleFinalStatus (copy), disconnectConnection (copy)
				disconnectConnection()
				Connection = attachOnLoaded(p2, handleFinalStatus)
			end)
			
			return function()
				-- upvalues: SubscribeToBindingResult (copy), Connection (ref), disconnectConnection (copy)
				SubscribeToBindingResult()
				disconnectConnection()
			end
		else
			local AttachOnLoadedResult = attachOnLoaded(p1, handleFinalStatus)
			
			return function()
				-- upvalues: AttachOnLoadedResult (ref)
				if AttachOnLoadedResult then
					AttachOnLoadedResult:Disconnect()
					AttachOnLoadedResult = nil
				end
			end
		end
	end, { p1, Callback })
end