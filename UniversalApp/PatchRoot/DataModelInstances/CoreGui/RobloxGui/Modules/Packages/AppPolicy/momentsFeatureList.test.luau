local Parent = script:FindFirstAncestor("AppPolicy").Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local DefaultHostFlagsModule = require(Parent.Dev.HostDev.defaultHostFlags)
local MomentsFeatureListModule = require(script.Parent.momentsFeatureList)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it

local function entries(...)
	return { ... }
end

local function experiments(A)
	return {
		policy = function(p1)
			-- upvalues: A (copy)
			return if p1 == "MomentsFeatureList" then A else nil
		end,
		logExposure = function() end,
		policyUserId = function()
			return nil
		end,
		variant = function()
			return nil
		end
	}
end

DescribeFunction("momentsFeatureList", function()
	-- upvalues: ItFunction (copy), ExpectFunction (copy), MomentsFeatureListModule (copy), experiments (copy), entries (copy), DefaultHostFlagsModule (copy)
	ItFunction("is the policy's strings, and empty without the policy", function()
		-- upvalues: ExpectFunction (upval), MomentsFeatureListModule (upval), experiments (upval), entries (upval), DefaultHostFlagsModule (upval)
		ExpectFunction(MomentsFeatureListModule(experiments(entries("a", "b")), DefaultHostFlagsModule())).toEqual({ "a", "b" })
		ExpectFunction(MomentsFeatureListModule(experiments(nil), DefaultHostFlagsModule())).toEqual({})
	end)
	ItFunction("is empty for a policy that is an object, not a list", function()
		-- upvalues: ExpectFunction (upval), MomentsFeatureListModule (upval), experiments (upval), DefaultHostFlagsModule (upval)
		ExpectFunction(MomentsFeatureListModule(experiments({ description = "moments_access" }), DefaultHostFlagsModule())).toEqual({})
	end)
	ItFunction("ignores non-string entries", function()
		-- upvalues: ExpectFunction (upval), MomentsFeatureListModule (upval), experiments (upval), entries (upval), DefaultHostFlagsModule (upval)
		ExpectFunction(MomentsFeatureListModule(experiments(entries("a", 3)), DefaultHostFlagsModule())).toEqual({ "a" })
	end)
	ItFunction("is the debug string split on commas when it is not empty, whatever the policy", function()
		-- upvalues: DefaultHostFlagsModule (upval), ExpectFunction (upval), MomentsFeatureListModule (upval), experiments (upval), entries (upval)
		local DefaultHostFlagsModuleResult = DefaultHostFlagsModule()
		DefaultHostFlagsModuleResult.FStringDebugMomentsFeatureList = "x,y"
		ExpectFunction(MomentsFeatureListModule(experiments(entries("a")), DefaultHostFlagsModuleResult)).toEqual({ "x", "y" })
		DefaultHostFlagsModuleResult.FStringDebugMomentsFeatureList = ""
		ExpectFunction(MomentsFeatureListModule(experiments(entries("a")), DefaultHostFlagsModuleResult)).toEqual({ "a" })
	end)
end)