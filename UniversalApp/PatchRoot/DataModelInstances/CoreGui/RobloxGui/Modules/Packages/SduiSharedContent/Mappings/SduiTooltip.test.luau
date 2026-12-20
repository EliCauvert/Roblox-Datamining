local Parent = script:FindFirstAncestor("SduiSharedContent").Parent
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local SduiTooltipModule = require(script.Parent.SduiTooltip)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Callback = FakeRuntimeHostsModule(JestGlobalsModule.afterEach)

local function UNTRACKED(_)
	return function() end
end

local function _(p1)
	return {
		props = function()
			-- upvalues: p1 (copy)
			return p1
		end
	}
end

DescribeFunction("SduiTooltip mapping", function()
	-- upvalues: ItFunction (copy), ExpectFunction (copy), SduiTooltipModule (copy), UNTRACKED (copy), DescribeFunction (copy), Callback (copy)
	ItFunction("SHOULD show an empty title when the server sends none, and the title it sends otherwise", function()
		-- upvalues: ExpectFunction (upval), SduiTooltipModule (upval), UNTRACKED (upval)
		local t = {}
		ExpectFunction(SduiTooltipModule.title({
			props = function()
				-- upvalues: t (copy)
				return t
			end
		}, UNTRACKED)).toBe("")
		local config = { title = "Early access" }
		ExpectFunction(SduiTooltipModule.title({
			props = function()
				-- upvalues: config (copy)
				return config
			end
		}, UNTRACKED)).toBe("Early access")
	end)
	DescribeFunction("create", function()
		-- upvalues: SduiTooltipModule (upval), ItFunction (upval), Callback (upval), ExpectFunction (upval), UNTRACKED (upval)
		local config = { title = "From the base" }
		local config1 = {
			inputs = function()
				-- upvalues: config (copy)
				return config
			end
		}
		
		local function _(p1)
			return {
				nested = function(_, _)
					-- upvalues: p1 (copy)
					return if p1 then {} else nil
				end
			}
		end
		
		local _ = function(p1)
			-- upvalues: SduiTooltipModule (upval), config1 (copy)
			return SduiTooltipModule.create(p1, config1)
		end
		
		ItFunction("SHOULD make no tooltip without an anchor, and the base's inputs with one", function()
			-- upvalues: Callback (upval), SduiTooltipModule (upval), config1 (copy), ExpectFunction (upval), UNTRACKED (upval), config (copy)
			Callback()
			local v1 = true
			local InputsFunction = SduiTooltipModule.create({
				nested = function(_, _)
					-- upvalues: v1 (copy)
					return if v1 then {} else nil
				end
			}, config1).inputs
			local v2 = false
			ExpectFunction(InputsFunction({
				nested = function(_, _)
					-- upvalues: v2 (copy)
					return if v2 then {} else nil
				end
			}, UNTRACKED)).toBeNil()
			local v3 = true
			ExpectFunction(InputsFunction({
				nested = function(_, _)
					-- upvalues: v3 (copy)
					return if v3 then {} else nil
				end
			}, UNTRACKED)).toBe(config)
		end)
	end)
end)