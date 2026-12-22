local JestGlobalsModule = require(script:FindFirstAncestor("PageRuntime").Parent.Dev.JestGlobals)
local CreatePullToRefreshModule = require(script.Parent.createPullToRefresh)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it

local function setup(Callback)
	-- upvalues: CreatePullToRefreshModule (copy)
	local Total = 0
	local v1 = nil
	local Reported = {}
	local Causes = {}
	
	return {
		pull = CreatePullToRefreshModule({
			clock = {
				now = function()
					-- upvalues: Total (ref)
					return Total
				end,
				delay = function(_, p1)
					-- upvalues: v1 (ref)
					v1 = p1
					
					return function()
						-- upvalues: v1 (upval)
						v1 = nil
					end
				end
			},
			refresh = function(p1)
				-- upvalues: Causes (copy), Callback (copy)
				table.insert(Causes, p1)
				
				return Callback(p1)
			end,
			reportError = function(p1)
				-- upvalues: Reported (copy)
				table.insert(Reported, p1)
			end
		}),
		reported = Reported,
		causes = Causes,
		advance = function(Amount)
			-- upvalues: Total (ref), v1 (ref)
			Total += Amount
			local Callback: () -> () = v1
			v1 = nil
			
			if Callback then
				Callback()
			end
		end
	}
end

DescribeFunction("createPullToRefresh", function()
	-- upvalues: ItFunction (copy), setup (copy), ExpectFunction (copy)
	ItFunction("reports a throwing refresh once, then spins the minimum and slides back", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local SetupResult = setup(function()
			error("boom")
		end)
		SetupResult.pull.dispatch("pull")
		ExpectFunction(#SetupResult.reported).toBe(1)
		ExpectFunction(SetupResult.pull.getPhase(false)).toBe("refreshing")
		SetupResult.advance(2)
		ExpectFunction(SetupResult.pull.getPhase(false)).toBe("tweenBack")
		SetupResult.pull.tweenBackDone()
		ExpectFunction(SetupResult.pull.getPhase(false)).toBe("idle")
	end)
	ItFunction("reports a rejected promise and settles", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local Flag = false
		local SetupResult = setup(function()
			-- upvalues: Flag (ref)
			return {
				andThen = function() end,
				catch = function(p1, Callback: (any) -> ())
					Callback("rejected")
					
					return p1
				end,
				finally = function(_, Callback: () -> ())
					-- upvalues: Flag (upval)
					Flag = true
					Callback()
				end
			}
		end)
		SetupResult.pull.dispatch("pull")
		ExpectFunction(Flag).toBe(true)
		ExpectFunction(SetupResult.reported).toEqual({ "rejected" })
		ExpectFunction(SetupResult.pull.getPhase(false)).toBe("refreshing")
	end)
	ItFunction("ignores a dispatch while it is not idle", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local SetupResult = setup(function()
			return nil
		end)
		SetupResult.pull.dispatch("tab-retap")
		SetupResult.pull.dispatch("pull")
		ExpectFunction(SetupResult.causes).toEqual({ "tab-retap" })
	end)
	ItFunction("refreshes on the last release only when pulled strictly past the threshold", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local SetupResult = setup(function()
			return nil
		end)
		local Pull = SetupResult.pull
		Pull.touchBegan()
		Pull.setPullOffset(-Pull.threshold)
		Pull.touchEnded()
		ExpectFunction(SetupResult.causes).toEqual({})
		Pull.touchBegan()
		Pull.touchBegan()
		Pull.setPullOffset(-Pull.threshold - 1)
		Pull.touchEnded()
		ExpectFunction(Pull.getIsTouching(false)).toBe(true)
		ExpectFunction(SetupResult.causes).toEqual({})
		Pull.touchEnded()
		ExpectFunction(Pull.getIsTouching(false)).toBe(false)
		ExpectFunction(SetupResult.causes).toEqual({ "pull" })
	end)
end)