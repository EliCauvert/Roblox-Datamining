local ReactCompilerRuntimeModule = require(game:GetService("CorePackages").Packages.ReactCompilerRuntime)
local Foundation = script:FindFirstAncestor("Foundation")
local _ = require(Foundation.Parent.React)
local ImageModule = require(Foundation.Components.Image)
local _ = require(Foundation.Components.Types)

local function CardMedia(p1)
	-- upvalues: ReactCompilerRuntimeModule (copy), CardMedia (copy), ImageModule (copy)
	local CgResult = ReactCompilerRuntimeModule.cg(11, CardMedia)
	local _UDim2_1 = nil
	local SizeConstraint = nil
	local FlexItem = nil
	
	if p1.isEnd then
		local _UDim2 = UDim2.new(0, p1.width, if p1.isFillHeight then 1 else 0, 0)
		local _Vector2 = Vector2.new(p1.width, 1e999)
		local CgResultEntry = CgResult[2]
		
		if CgResult[1] ~= _Vector2 then
			CgResultEntry = { MaxSize = _Vector2 }
			CgResult[1] = _Vector2
			CgResult[2] = CgResultEntry
		end
		local CgResultEntry1 = CgResult[4]
		
		if CgResult[3] ~= true then
			CgResultEntry1 = {
				FlexMode = Enum.UIFlexMode.Shrink,
				ItemLineAlignment = Enum.ItemLineAlignment.Stretch
			}
			CgResult[3] = true
			CgResult[4] = CgResultEntry1
		end
		_UDim2_1 = _UDim2
		SizeConstraint = CgResultEntry
		FlexItem = CgResultEntry1
	else
		_UDim2_1 = UDim2.new(1, 0, 0, p1.bottomHeight)
		SizeConstraint = nil
		FlexItem = nil
	end
	local Text = ("" .. tostring(p1.testId)) .. "--image"
	local CgResultEntry = CgResult[11]
	
	if CgResult[5] ~= p1.image or CgResult[6] ~= p1.tag or CgResult[7] ~= Text or CgResult[8] ~= _UDim2_1 or CgResult[9] ~= SizeConstraint or CgResult[10] ~= FlexItem then
		CgResultEntry = ReactCompilerRuntimeModule.jsx(ImageModule, {
			LayoutOrder = 2,
			Image = p1.image,
			ScaleType = Enum.ScaleType.Crop,
			tag = p1.tag,
			Size = _UDim2_1,
			sizeConstraint = SizeConstraint,
			flexItem = FlexItem,
			testId = Text
		})
		local Tag = p1.tag
		CgResult[5] = p1.image
		CgResult[6] = Tag
		CgResult[7] = Text
		CgResult[8] = _UDim2_1
		CgResult[9] = SizeConstraint
		CgResult[10] = FlexItem
		CgResult[11] = CgResultEntry
	end
	return CgResultEntry
end

ReactCompilerRuntimeModule.am(CardMedia, {
	"bottomHeight", "image", "isEnd", "isFillHeight", "tag", "testId", "width"
})

return CardMedia