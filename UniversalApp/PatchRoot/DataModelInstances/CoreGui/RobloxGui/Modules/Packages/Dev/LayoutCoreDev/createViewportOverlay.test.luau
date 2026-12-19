local JestGlobalsModule = require(script:FindFirstAncestor("LayoutCoreDev").Parent.Parent.Dev.JestGlobals)
local ExpectFunction = JestGlobalsModule.expect
local ItFunction: (any, any) -> () = JestGlobalsModule.it
local CreateViewportOverlayModule = require(script.Parent.createViewportOverlay)
ItFunction("is empty until the viewport is learned", function()
	-- upvalues: CreateViewportOverlayModule (copy), ExpectFunction (copy)
	local Frame = Instance.new("Frame")
	local ViewportOverlayModule = CreateViewportOverlayModule(Frame, Vector2.new(1200, 800))
	ExpectFunction(ViewportOverlayModule.overlay.Parent).toBe(Frame)
	ExpectFunction(ViewportOverlayModule.overlay.Size).toEqual(UDim2.fromOffset(0, 0))
	ViewportOverlayModule.learnViewport()
	ExpectFunction(ViewportOverlayModule.overlay.Size).toEqual(UDim2.fromOffset(1200, 800))
	Frame:Destroy()
end)