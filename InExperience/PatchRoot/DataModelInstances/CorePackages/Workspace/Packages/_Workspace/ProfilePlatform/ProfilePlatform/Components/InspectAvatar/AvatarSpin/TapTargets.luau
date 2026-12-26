-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 4.6ms ]]

local _ = require(script.Parent.CalloutLayout)
local _ = require(script.Parent.ItemAnchors)
local ItemVisibilityModule = require(script.Parent.ItemVisibility)
local _ = require(script.Parent.PinSeparation)
local ViewportProjectionModule = require(script.Parent.ViewportProjection)

local function coversPart(p1, Part, p2): boolean
	local Covers = p1.covers
	
	return (p1.part == Part or Covers ~= nil and (Covers[Part.Name] == true and Part.Parent == p1.part.Parent)) and (not p1.frontOnly or Part.CFrame:PointToObjectSpace(p2).Z <= 0)
end

local Module = { PIN_HIT_SIZE = 28 }

function Module.isOverPinOrCard(Vector, List, List1): boolean
	-- upvalues: Module (copy)
	for _, Vector1 in List do
		if Vector1.x <= Vector.X and Vector.X <= Vector1.x + Vector1.width and Vector1.y <= Vector.Y and Vector.Y <= Vector1.y + Vector1.height then
			return true
		end
	end
	local PinHitSizeRatio = Module.PIN_HIT_SIZE / 2
	
	for _, Value in List1 do
		if Value.opacity > 0 and math.abs(Vector.X - Value.position.X) <= PinHitSizeRatio and math.abs(Vector.Y - Value.position.Y) <= PinHitSizeRatio then
			return true
		end
	end
	return false
end

function Module.findTappedItem(p1, List, p2, p3)
	-- upvalues: ViewportProjectionModule (copy), ItemVisibilityModule (copy)
	local AbsoluteSize = p1.viewportFrame.AbsoluteSize
	
	if AbsoluteSize.X <= 0 or AbsoluteSize.Y <= 0 then
		return nil
	end
	local Camera = p1.camera
	local ViewportToRayResult: number = ViewportProjectionModule.viewportToRay(Camera.CFrame, Camera.FieldOfView, AbsoluteSize, p2)
	local RaycastResult = p1.worldModel:Raycast(Camera.CFrame.Position, ViewportToRayResult * 200, (ItemVisibilityModule.visibleCharacterParams(p1.worldModel, p1.character)))
	
	if not RaycastResult then
		return nil
	end
	local Hit = RaycastResult.Instance
	
	local function isPinShown(ItemId): boolean --[[ Line: 84 | Recovered 2 calls inlined by the compiler ]]
		-- upvalues: p3 (copy)
		local v1 = if p3 then p3[ItemId] else nil
		
		return v1 ~= nil and v1.opacity > 0
	end
	
	local ItemId = nil
	local A = 0
	
	for _, Value in List do
		for _, Anchor in Value.anchors do
			local Target = Anchor.target
			local B = 0
			
			if Target == Anchor.part or Hit ~= Target and not Hit:IsDescendantOf(Target) then
				if Hit:IsA("BasePart") then
					local Position = RaycastResult.Position
					local Covers = Anchor.covers
					local IsPartMatch: boolean = Anchor.part == Hit or Covers ~= nil and (Covers[Hit.Name] == true and Hit.Parent == Anchor.part.Parent)
					
					if if IsPartMatch then not Anchor.frontOnly or Hit.CFrame:PointToObjectSpace(Position).Z <= 0 else false then
						local IsNotHead: boolean = Target:IsA("Accessory") and Anchor.part.Name ~= "Head"
						B = if IsNotHead then 2 else 1
					end
				end
			else
				B = 3
			end
			local Flag = false
			
			if B > 0 then
				Flag = false
				
				if B == A then
					local ItemId1 = Value.itemId
					Flag = isPinShown(ItemId1)
					
					if Flag then
						local Enabled = false
						
						if ItemId ~= nil then
							Enabled = isPinShown(ItemId)
						end
						Flag = not Enabled
					end
				end
			end
			if A < B or Flag then
				ItemId = Value.itemId
				A = B
			end
		end
	end
	return ItemId
end

return Module