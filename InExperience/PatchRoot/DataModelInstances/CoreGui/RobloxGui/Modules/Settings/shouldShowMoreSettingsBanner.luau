-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.8ms ]]

local CorePackages = game:GetService("CorePackages")
local IsPioneerLaunch = require(CorePackages.Workspace.Packages.PioneerUtils).isPioneerLaunch
local v1 = nil

local function getAccessResponseEnum()
	-- upvalues: v1 (ref), CorePackages (copy)
	local v2 = v1
	
	if v2 then
		return v2
	else
		local AccessResponseEnum = require(CorePackages.Workspace.Packages.AccountUpgrade.Eligibility).AccessResponseEnum
		v1 = AccessResponseEnum
		
		return AccessResponseEnum
	end
end

local function defaultGetAvailability()
	-- upvalues: CorePackages (copy)
	return require(CorePackages.Workspace.Packages.AccountUpgrade.Eligibility).getAvailability(require(CorePackages.Workspace.Packages.AccountUpgrade.AccountUpgradeFlow).Pioneer)
end

local Meta = setmetatable({}, { __mode = "k" })

local function getAvailabilityOnce(Callback) --[[ Line: 36 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: Meta (copy), v1 (ref), CorePackages (copy)
	local Entry = Meta[Callback]
	
	if Entry then
		return Entry
	end
	local CallbackResult = Callback()
	local Access = CallbackResult.access
	local AccessResponseEnum = v1
	
	if not AccessResponseEnum then
		AccessResponseEnum = require(CorePackages.Workspace.Packages.AccountUpgrade.Eligibility).AccessResponseEnum
		v1 = AccessResponseEnum
	end
	if Access == AccessResponseEnum.Denied then
		Meta[Callback] = CallbackResult
	end
	return CallbackResult
end

return function(p1, p2): boolean
	-- upvalues: IsPioneerLaunch (copy), defaultGetAvailability (copy), Meta (copy), v1 (ref), CorePackages (copy), getAvailabilityOnce (copy)
	if not (p1 or IsPioneerLaunch)() then
		return false
	end
	local p3 = p2 or defaultGetAvailability
	local AvailabilityOnce = getAvailabilityOnce(p3)
	local Access = AvailabilityOnce.access
	local AccessResponseEnum = v1
	
	if not AccessResponseEnum then
		AccessResponseEnum = require(CorePackages.Workspace.Packages.AccountUpgrade.Eligibility).AccessResponseEnum
		v1 = AccessResponseEnum
	end
	return Access == AccessResponseEnum.Denied
end