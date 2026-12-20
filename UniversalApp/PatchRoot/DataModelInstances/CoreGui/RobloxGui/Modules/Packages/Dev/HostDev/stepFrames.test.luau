local JestGlobalsModule = require(script:FindFirstAncestor("HostDev").Parent.Parent.Dev.JestGlobals)
local ExpectFunction = JestGlobalsModule.expect
local ItFunction: (any, any) -> () = JestGlobalsModule.it
local StepFramesModule = require(script.Parent.stepFrames)
ItFunction("takes the counted frames and checks after each", function()
	-- upvalues: StepFramesModule (copy), ExpectFunction (copy)
	local List = {}
	StepFramesModule(4, "four frames", {
		eachFrame = function(p1)
			-- upvalues: List (copy)
			table.insert(List, p1)
		end
	})
	ExpectFunction(List).toEqual({ 1, 2, 3, 4 })
end)
ItFunction("takes the caller's step for each frame", function()
	-- upvalues: StepFramesModule (copy), ExpectFunction (copy)
	local Count = 0
	StepFramesModule(3, "stepped", {
		step = function()
			-- upvalues: Count (ref)
			Count += 1
			task.wait()
		end
	})
	ExpectFunction(Count).toBe(3)
end)
ItFunction("names why the frames were taken when a per-frame check fails", function()
	-- upvalues: StepFramesModule (copy), ExpectFunction (copy)
	local Success, Result = pcall(function()
		-- upvalues: StepFramesModule (upval)
		StepFramesModule(5, "the header holds", {
			eachFrame = function(p1)
				if p1 == 3 then
					error("moved")
				end
			end
		})
	end)
	ExpectFunction(Success).toBe(false)
	ExpectFunction((tostring(Result))).toContain("stepFrames (the header holds) failed on frame 3 of 5")
	ExpectFunction((tostring(Result))).toContain("moved")
end)