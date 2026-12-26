-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.8ms ]]

local DataHydration = script:FindFirstAncestor("DataHydration")
local Parent = DataHydration.Parent
local SignalsModule = require(Parent.Signals)
local PromiseModule = require(Parent.Promise)
local _ = require(Parent.HttpClient)
local CreateSingleEntityResolverModule = require(DataHydration.createSingleEntityResolver)
local DataStatus = require(DataHydration.DataHydrationTypes).DataStatus
local FetchAvatarBackgroundModule = require(script.Parent.fetchAvatarBackground)
local GetAvatarBackgroundImageUrlModule = require(script.Parent.getAvatarBackgroundImageUrl)
local _ = require(script.Parent.AvatarBackgroundStoreTypes)

return function(p1)
	-- upvalues: CreateSingleEntityResolverModule (copy), FetchAvatarBackgroundModule (copy), GetAvatarBackgroundImageUrlModule (copy), PromiseModule (copy), SignalsModule (copy), DataStatus (copy)
	local p2 = p1 or {}
	local Data = { network = p2.network, baseUrl = p2.baseUrl }
	local T = {}
	local SingleEntityResolverModule = CreateSingleEntityResolverModule(function(p3)
		-- upvalues: FetchAvatarBackgroundModule (upval), Data (copy)
		return FetchAvatarBackgroundModule(p3, Data)
	end, {
		cache = { ttlSeconds = p2.ttlSeconds },
		resolver = {
			replaceItems = true,
			onClear = function()
				-- upvalues: T (ref)
				local T1 = T
				T = {}
				
				for _, Value in T1 do
					Value("avatar background store was cleared")
				end
			end
		}
	})
	
	return {
		getAndFetchAvatarBackground = function(p3)
			-- upvalues: SingleEntityResolverModule (copy)
			return (SingleEntityResolverModule.getAndFetch((tonumber(p3))))
		end,
		getAndFetchAvatarBackgroundImageUrl = function(p3, p4)
			-- upvalues: SingleEntityResolverModule (copy), GetAvatarBackgroundImageUrlModule (upval)
			local DataResult = SingleEntityResolverModule.getAndFetch((tonumber(p3))).data(p4)
			local AssetId = DataResult and DataResult.assetId
			
			return if AssetId then GetAvatarBackgroundImageUrlModule(AssetId) else nil
		end,
		awaitAvatarBackground = function(p3)
			-- upvalues: SingleEntityResolverModule (copy), PromiseModule (upval), T (ref), SignalsModule (upval), DataStatus (upval)
			local AndFetch = SingleEntityResolverModule.getAndFetch((tonumber(p3)))
			
			return PromiseModule.new(function(Callback1, Callback3, Callback: (any) -> ())
				-- upvalues: T (upval), SignalsModule (upval), AndFetch (copy), DataStatus (upval)
				local Flag = false
				local Callback2 = nil
				local T1 = {}
				
				local function settle() --[[ Line: 64 | Recovered 2 calls inlined by the compiler ]]
					-- upvalues: Flag (ref), T (upval), T1 (copy), Callback2 (ref)
					Flag = true
					T[T1] = nil
					
					if Callback2 then
						Callback2()
					end
				end
				
				T[T1] = function(p4)
					-- upvalues: Flag (ref), Callback3 (copy), settle (copy)
					if not Flag then
						Flag = true
						Callback3(p4)
						task.defer(settle)
					end
				end
				
				Callback2 = SignalsModule.createEffect(function(p4)
					-- upvalues: AndFetch (upval), Flag (ref), DataStatus (upval), Callback1 (copy), Callback3 (copy), T (upval), T1 (copy), Callback2 (ref), settle (copy)
					local StatusResult = AndFetch.status(p4)
					
					if Flag or StatusResult == DataStatus.NotReady then return end
					if StatusResult == DataStatus.Ready then
						Callback1(AndFetch.data(false) or {})
					else
						Callback3("Avatar background lookup failed")
					end
					settle()
				end)
				
				if Flag then
					settle()
				end
				Callback(settle)
			end)
		end,
		clear = SingleEntityResolverModule.clear,
		dispose = function()
			-- upvalues: T (ref), SingleEntityResolverModule (copy)
			local T1 = T
			T = {}
			
			for _, Value in T1 do
				Value("avatar background store was cleared")
			end
			SingleEntityResolverModule.dispose()
		end
	}
end