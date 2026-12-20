local LayoutCoreErrorsModule = require(script.Parent.Generated.LayoutCoreErrors)
local TextService = game:GetService("TextService")
local Family = Font.fromEnum(Enum.Font.BuilderSans).Family
local config = {
	[Enum.FontWeight.Regular] = Enum.Font.BuilderSans,
	[Enum.FontWeight.Medium] = Enum.Font.BuilderSansMedium,
	[Enum.FontWeight.Bold] = Enum.Font.BuilderSansBold,
	[Enum.FontWeight.ExtraBold] = Enum.Font.BuilderSansExtraBold
}
local LayoutCoreUnmeasuredFaces = require(script:FindFirstAncestor("LayoutCore").Parent.Host.hostScoped)("LayoutCore.unmeasuredFaces", function(_)
	return { faces = {}, dispose = function() end }
end)

local function reportUnmeasured(p1, p2)
	-- upvalues: LayoutCoreUnmeasuredFaces (copy), LayoutCoreErrorsModule (copy)
	local Text: string = `{p1.Family}|{p1.Weight.Name}|{p1.Style.Name}`
	local Faces = LayoutCoreUnmeasuredFaces.get().faces
	
	if not Faces[Text] then
		Faces[Text] = true
		LayoutCoreErrorsModule.report("unmeasuredFace", p2, { source = "LayoutCore.textWidth", face = Text })
		
		return
	end
end

local function _(Text, p1, Size, X)
	-- upvalues: TextService (copy), reportUnmeasured (copy)
	local X1 = nil
	local v1 = false
	local Text1 = "the face was not loaded"
	task.spawn(function()
		-- upvalues: Text (copy), p1 (copy), Size (copy), X (copy), TextService (upval), X1 (ref), Text1 (ref), v1 (ref)
		local GetTextBoundsParams = Instance.new("GetTextBoundsParams")
		GetTextBoundsParams.Text = Text
		GetTextBoundsParams.Font = p1
		GetTextBoundsParams.Size = Size
		GetTextBoundsParams.Width = if X < 1e999 then X else 0
		local Success, Result = pcall(function()
			-- upvalues: TextService (upval), GetTextBoundsParams (copy)
			return TextService:GetTextBoundsAsync(GetTextBoundsParams)
		end)
		GetTextBoundsParams:Destroy()
		
		if Success then
			X1 = Result.X
		else
			Text1 = tostring(Result)
		end
		v1 = true
	end)
	
	if v1 and X1 ~= nil then
		return X1
	else
		reportUnmeasured(p1, Text1)
		
		return nil
	end
end

return function(Text, p1, X: number)
	-- upvalues: Family (copy), config (copy), TextService (copy), reportUnmeasured (copy)
	if Text == "" then
		return 0
	end
	local _Font = p1.Font
	local Floored = math.floor(p1.FontSize)
	local Entry = if _Font.Family == Family and _Font.Style == Enum.FontStyle.Normal then config[_Font.Weight] else nil
	local X1 = nil
	
	if Entry == nil then
		local X2 = nil
		local v1 = false
		local Text1 = "the face was not loaded"
		task.spawn(function()
			-- upvalues: Text (copy), _Font (copy), Floored (copy), X (copy), TextService (upval), X2 (ref), Text1 (ref), v1 (ref)
			local GetTextBoundsParams = Instance.new("GetTextBoundsParams")
			GetTextBoundsParams.Text = Text
			GetTextBoundsParams.Font = _Font
			GetTextBoundsParams.Size = Floored
			GetTextBoundsParams.Width = if X < 1e999 then X else 0
			local Success, Result = pcall(function()
				-- upvalues: TextService (upval), GetTextBoundsParams (copy)
				return TextService:GetTextBoundsAsync(GetTextBoundsParams)
			end)
			GetTextBoundsParams:Destroy()
			
			if Success then
				X2 = Result.X
			else
				Text1 = tostring(Result)
			end
			v1 = true
		end)
		
		if v1 and X2 ~= nil then
			X1 = X2
		else
			reportUnmeasured(_Font, Text1)
			X1 = nil
		end
	else
		X1 = TextService:GetTextSize(Text, Floored, Entry, Vector2.new(X, 1e999)).X
	end
	return if X1 == nil then nil else math.min(X1, X)
end