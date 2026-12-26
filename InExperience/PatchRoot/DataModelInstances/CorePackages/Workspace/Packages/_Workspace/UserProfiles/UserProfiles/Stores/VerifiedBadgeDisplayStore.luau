-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.9ms ]]

local SignalsModule = require(script:FindFirstAncestor("UserProfiles").Parent.Signals)
local CreateSignalFunction = SignalsModule.createSignal
local CreateComputedFunction = SignalsModule.createComputed
local T = {}
local GetResult = require(script.Parent.UserProfileStore).get()

local function getOrCreateUserSignal(Key) --[[ Line: 22 | Recovered 3 calls inlined by the compiler ]]
	-- upvalues: T (ref), CreateSignalFunction (copy)
	if not T[Key] then
		local Signal, Signal2 = CreateSignalFunction(false)
		T[Key] = { getter = Signal, setter = Signal2 }
	end
	return T[Key]
end

local function hasUserVerifiedBadge(p1, p2)
	-- upvalues: GetResult (copy)
	local Success, Result = pcall(GetResult.fetchNamesByUserIds({ (tostring(p1)) }), p2)
	
	if not Success then
		Result = { status = "failed", data = {} }
	end
	if Result.status == "success" and #Result.data > 0 and Result.data[1].getIsVerified then
		return Result.data[1].getIsVerified(p2)
	else
		return false
	end
end

local Methods = {
	setBadgeVisibility = function(p1, p2)
		-- upvalues: T (ref), CreateSignalFunction (copy), getOrCreateUserSignal (copy)
		getOrCreateUserSignal(p1).setter(p2)
	end,
	getBadgeVisibilitySignal = function(p1)
		-- upvalues: T (ref), CreateSignalFunction (copy), CreateComputedFunction (copy), hasUserVerifiedBadge (copy), getOrCreateUserSignal (copy)
		local OrCreateUserSignal = getOrCreateUserSignal(p1)
		
		return CreateComputedFunction(function(p2)
			-- upvalues: hasUserVerifiedBadge (upval), p1 (copy), OrCreateUserSignal (copy)
			local HasUserVerifiedBadge = hasUserVerifiedBadge(p1, p2)
			local Ter = OrCreateUserSignal.getter(p2)
			
			return HasUserVerifiedBadge and Ter
		end)
	end,
	isBadgeVisible = function(p1)
		-- upvalues: hasUserVerifiedBadge (copy), T (ref), CreateSignalFunction (copy), getOrCreateUserSignal (copy)
		local HasUserVerifiedBadge = hasUserVerifiedBadge(p1, false)
		local Ter = getOrCreateUserSignal(p1).getter(false)
		
		return HasUserVerifiedBadge and Ter
	end,
	reset = function()
		-- upvalues: T (ref)
		T = {}
	end
}

return {
	get = function()
		-- upvalues: Methods (copy)
		return Methods
	end
}