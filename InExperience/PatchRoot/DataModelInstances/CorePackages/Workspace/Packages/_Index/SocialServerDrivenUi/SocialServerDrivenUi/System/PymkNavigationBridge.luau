-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.3ms ]]

local Signal = require(script:FindFirstAncestor("SocialServerDrivenUi").Parent.AppCommonLib).Signal
local v1 = nil
local v2 = nil

local function getOpenProfileRequested() --[[ Line: 15 | Recovered 2 calls inlined by the compiler ]]
	-- upvalues: v1 (ref), Signal (copy)
	local v3 = v1
	
	if v3 == nil then
		local NewSignal = Signal.new()
		v1 = NewSignal
		
		return NewSignal
	else
		return v3
	end
end

local function getOpenAddFriendsRequested() --[[ Line: 26 | Recovered 2 calls inlined by the compiler ]]
	-- upvalues: v2 (ref), Signal (copy)
	local v3 = v2
	
	if v3 == nil then
		local NewSignal = Signal.new()
		v2 = NewSignal
		
		return NewSignal
	else
		return v3
	end
end

return {
	requestOpenProfile = function(UserId, ExtraProps)
		-- upvalues: v1 (ref), Signal (copy), getOpenProfileRequested (copy)
		local OpenProfileRequested = getOpenProfileRequested()
		OpenProfileRequested:fire({ userId = UserId, extraProps = ExtraProps })
	end,
	subscribeOpenProfile = function(p1)
		-- upvalues: v1 (ref), Signal (copy), getOpenProfileRequested (copy)
		local OpenProfileRequested = getOpenProfileRequested()
		return OpenProfileRequested:connect(p1)
	end,
	requestOpenAddFriends = function()
		-- upvalues: v2 (ref), Signal (copy), getOpenAddFriendsRequested (copy)
		local OpenAddFriendsRequested = getOpenAddFriendsRequested()
		OpenAddFriendsRequested:fire()
	end,
	subscribeOpenAddFriends = function(p1)
		-- upvalues: v2 (ref), Signal (copy), getOpenAddFriendsRequested (copy)
		local OpenAddFriendsRequested = getOpenAddFriendsRequested()
		return OpenAddFriendsRequested:connect(p1)
	end
}