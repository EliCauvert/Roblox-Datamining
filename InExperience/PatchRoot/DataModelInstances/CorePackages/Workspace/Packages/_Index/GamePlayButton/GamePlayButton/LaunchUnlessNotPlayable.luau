-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.3ms ]]

local GamePlayButton = script:FindFirstAncestor("GamePlayButton")
local FetchGamePlayabilityAndProductInfo = require(GamePlayButton.Parent.GameDetailRodux).FetchGamePlayabilityAndProductInfo
local GetFFlagLuaAppFetchPlayabilityKillSwitchModule = require(GamePlayButton.Flags.GetFFlagLuaAppFetchPlayabilityKillSwitch)
local T = {}

return function(p1, p2, Callback, Callback1)
	-- upvalues: T (copy), GetFFlagLuaAppFetchPlayabilityKillSwitchModule (copy), FetchGamePlayabilityAndProductInfo (copy)
	return function(p3)
		-- upvalues: p2 (copy), Callback1 (copy), Callback (copy), T (upval), GetFFlagLuaAppFetchPlayabilityKillSwitchModule (upval), FetchGamePlayabilityAndProductInfo (upval), p1 (copy)
		local function routeByPlayability()
			-- upvalues: p3 (copy), p2 (upval), Callback1 (upval), Callback (upval)
			local PlayabilityStatusEntry = p3:getState().PlayabilityStatus[p2]
			
			if PlayabilityStatusEntry and PlayabilityStatusEntry.isPlayable == false then
				Callback1()
			else
				Callback()
			end
		end
		
		local function settle()
			-- upvalues: T (upval), p2 (upval), p3 (copy), Callback1 (upval), Callback (upval)
			T[p2] = nil
			local PlayabilityStatusEntry = p3:getState().PlayabilityStatus[p2]
			
			if PlayabilityStatusEntry and PlayabilityStatusEntry.isPlayable == false then
				Callback1()
			else
				Callback()
			end
		end
		
		if T[p2] then return end
		if p3:getState().PlayabilityStatus[p2] ~= nil then
			local PlayabilityStatusEntry = p3:getState().PlayabilityStatus[p2]
			
			if PlayabilityStatusEntry and PlayabilityStatusEntry.isPlayable == false then
				Callback1()
			else
				Callback()
			end
		elseif GetFFlagLuaAppFetchPlayabilityKillSwitchModule() then
			Callback()
		else
			T[p2] = true
			p3:dispatch(FetchGamePlayabilityAndProductInfo.Fetch(p1, p2)):andThen(settle, settle)
		end
	end
end