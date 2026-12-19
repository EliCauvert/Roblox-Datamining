local Parent = script:FindFirstAncestor("Components").Parent.Parent
local CreateMeasureBeforeShowModule = require(Parent.LayoutCore.MeasureBeforeShow.createMeasureBeforeShow)
local CreateSettleModule = require(Parent.Dev.HostDev.createSettle)
local FakeRuntimeHostsWithDisplayModule = require(Parent.Dev.AdaptivityDev.fakeRuntimeHostsWithDisplay)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local FoundationModule = require(Parent.Foundation)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ReactTestingLibraryModule = require(Parent.Dev.ReactTestingLibrary)
local TileHoverShadowModule = require(script.Parent.TileHoverShadow)
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Callback1 = FakeRuntimeHostsWithDisplayModule(AfterEachFunction)
local Callback = CreateSettleModule(ReactTestingLibraryModule.waitFor)
AfterEachFunction(function()
	-- upvalues: ReactTestingLibraryModule (copy)
	ReactTestingLibraryModule.cleanup()
end)
DescribeFunction("TileHoverShadow", function()
	-- upvalues: ItFunction (copy), Callback1 (copy), CreateMeasureBeforeShowModule (copy), TypedReactModule (copy), FoundationModule (copy), TileHoverShadowModule (copy), ReactTestingLibraryModule (copy), ExpectFunction (copy), Callback (copy)
	ItFunction("SHOULD show once the CTA's height settles, within 3 frames of a resizing zoom frame", function()
		-- upvalues: Callback1 (upval), CreateMeasureBeforeShowModule (upval), TypedReactModule (upval), FoundationModule (upval), TileHoverShadowModule (upval), ReactTestingLibraryModule (upval), ExpectFunction (upval), Callback (upval)
		local _, CallbackResult2 = Callback1(nil)
		local HoverGameTile = CreateMeasureBeforeShowModule({ name = "hover GameTile", shouldHideWatchedRoot = false })
		local Ref = { current = nil }
		
		local function attachCta(p1)
			-- upvalues: HoverGameTile (copy)
			HoverGameTile.attach(p1)
			HoverGameTile.attachExtent(p1)
		end
		
		local function render(YOffset)
			-- upvalues: TypedReactModule (upval), FoundationModule (upval), Ref (copy), attachCta (copy), TileHoverShadowModule (upval), HoverGameTile (copy)
			return TypedReactModule.createElement(FoundationModule.FoundationProvider, {}, {
				Zoom = TypedReactModule.createElement("Frame", { Size = UDim2.fromOffset(200, YOffset), ref = Ref }, {
					Cta = TypedReactModule.createElement("Frame", { Size = UDim2.fromOffset(100, 80), ref = attachCta }),
					Hover = TypedReactModule.createElement(TileHoverShadowModule, {
						hoverPadding = 8,
						containmentPadding = 4,
						step = HoverGameTile
					})
				})
			})
		end
		
		local RenderResult = ReactTestingLibraryModule.render(render(300))
		local Shadow = Ref.current:FindFirstChild("Shadow")
		ExpectFunction(Shadow.Visible).toBe(false)
		local Count = 0
		while not HoverGameTile.isShown(false) and Count < 6 do
			Count += 1
			ReactTestingLibraryModule.act(function()
				-- upvalues: RenderResult (copy), render (copy), Count (ref)
				RenderResult.rerender(render(Count * 2 + 300))
			end)
			task.wait()
		end
		ExpectFunction(HoverGameTile.isShown(false)).toBe(true)
		ExpectFunction(Count).toBeLessThanOrEqual(3)
		ExpectFunction(HoverGameTile.extentHeight(false)).toBe(80)
		Callback(function()
			-- upvalues: ExpectFunction (upval), Shadow (copy)
			ExpectFunction(Shadow.Visible).toBe(true)
		end)
		HoverGameTile.dispose()
		CallbackResult2.destroy()
	end)
end)