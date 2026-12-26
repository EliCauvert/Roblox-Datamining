-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.6ms ]]

local Parent = script.Parent.Parent
local Parent1 = Parent.Parent
local ReactModule = require(Parent1.React)
local ReactUtilsModule = require(Parent1.ReactUtils)
local MockStyleComponentModule = require(Parent.Utility.mockStyleComponent)
local RenderFunction = require(Parent1.Dev.ReactTestingLibrary).render
local BenchmarkFunction = require(Parent1.Dev.JestBenchmark).benchmark

function measureFPS(p1, p2)
	task.wait()
	task.wait()
	p1.start("fps")
	task.wait(p2 or 0.5)
	p1.stop()
end

function mountComponentTimes(p1, p2, p3)
	-- upvalues: MockStyleComponentModule (copy), BenchmarkFunction (copy), RenderFunction (copy)
	local T = {}
	
	for i = 1, p2 do
		T[i] = p1
	end
	local MockStyleComponentModuleResult = MockStyleComponentModule(T)
	BenchmarkFunction(`Mount {p3} {p2} times`, function()
		-- upvalues: RenderFunction (upval), MockStyleComponentModuleResult (copy)
		RenderFunction(MockStyleComponentModuleResult):unmount()
	end)
end

function AutoScrollingFrame(p4)
	-- upvalues: ReactUtilsModule (copy), ReactModule (copy)
	return ReactModule.createElement("ScrollingFrame", {
		Size = UDim2.fromOffset(100, 100),
		CanvasSize = UDim2.fromOffset(100, 0),
		CanvasPosition = ReactUtilsModule.useClock():map(function(Scale: number): Vector2
			return Vector2.new(0, Scale * 10000)
		end),
		AutomaticCanvasSize = Enum.AutomaticSize.Y
	}, p4.children)
end

function scrollComponentTimes(p4, p5: number, p6)
	-- upvalues: ReactModule (copy), MockStyleComponentModule (copy), BenchmarkFunction (copy), RenderFunction (copy)
	local UIListLayouts = {}
	
	for i = 1, p5 do
		UIListLayouts[i] = p4
	end
	UIListLayouts[p5 + 1] = ReactModule.createElement("UIListLayout", {
		HorizontalAlignment = Enum.HorizontalAlignment.Left,
		VerticalAlignment = Enum.VerticalAlignment.Top,
		FillDirection = Enum.FillDirection.Vertical
	})
	local MockStyleComponentModuleResult = MockStyleComponentModule(ReactModule.createElement(AutoScrollingFrame, {}, UIListLayouts))
	BenchmarkFunction(`Scroll {p6} {p5} times`, function(p7)
		-- upvalues: RenderFunction (upval), MockStyleComponentModuleResult (copy)
		local RenderResult = RenderFunction(MockStyleComponentModuleResult)
		measureFPS(p7)
		RenderResult:unmount()
	end)
end

return {
	mountComponentTimes = mountComponentTimes,
	scrollComponentTimes = scrollComponentTimes,
	measureFPS = measureFPS
}