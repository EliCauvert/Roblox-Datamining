local JestGlobalsModule = require(script:FindFirstAncestor("LayoutCore").Parent.Dev.JestGlobals)
local WholePixelsModule = require(script.Parent.wholePixels)
local ExpectFunction = JestGlobalsModule.expect
JestGlobalsModule.it("is the offset the engine's UDim holds, for whole, fractional and negative numbers", function()
	-- upvalues: ExpectFunction (copy), WholePixelsModule (copy)
	for _, Pixels in {
		42.667, -8.533, 0.6, -0.6, 40, -4, 0
	} do
		ExpectFunction({ pixels = Pixels, offset = WholePixelsModule(Pixels) }).toEqual({ pixels = Pixels, offset = UDim.new(0, Pixels).Offset })
	end
end)