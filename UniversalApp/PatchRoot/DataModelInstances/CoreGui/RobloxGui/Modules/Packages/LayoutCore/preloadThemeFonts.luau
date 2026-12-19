local Parent = script:FindFirstAncestor("LayoutCore").Parent
local TokensAtModule = require(Parent.DesignTokens.tokensAt)
local SignalsModule = require(Parent.Signals)
local LayoutCoreErrorsModule = require(script.Parent.Generated.LayoutCoreErrors)
local LayoutCore = require(Parent.Host.createLogger)("LayoutCore")

local function facesOf(Typography)
	local t = {}
	
	for _, value in Typography do
		local _Font = value.Font
		
		if typeof(_Font) == "Font" then
			local Text: string = `{_Font.Family}|{_Font.Weight.Name}|{_Font.Style.Name}`
			
			if t[Text] == nil then
				t[Text] = { font = _Font, size = math.floor(value.FontSize or 1) }
			end
		end
	end
	return t
end

return function(p1, p2)
	-- upvalues: TokensAtModule (copy), facesOf (copy), SignalsModule (copy), LayoutCoreErrorsModule (copy), LayoutCore (copy)
	local FacesOfResult = facesOf(TokensAtModule(p1, p2.getDevice(false), p2.getTokenScale(false)).Typography)
	local Count = 0
	
	for _ in FacesOfResult do
		Count += 1
	end
	local Signal, Signal2 = SignalsModule.createSignal(Count == 0)
	local TextService = game:GetService("TextService")
	
	for Face, value in FacesOfResult do
		task.spawn(function()
			-- upvalues: value (copy), TextService (copy), LayoutCoreErrorsModule (upval), Face (copy), LayoutCore (upval), Count (ref), Signal2 (copy)
			local GetTextBoundsParams = Instance.new("GetTextBoundsParams")
			GetTextBoundsParams.Text = "x"
			GetTextBoundsParams.Font = value.font
			GetTextBoundsParams.Size = value.size
			local Success, Result = pcall(function()
				-- upvalues: TextService (upval), GetTextBoundsParams (copy)
				TextService:GetTextBoundsAsync(GetTextBoundsParams)
			end)
			GetTextBoundsParams:Destroy()
			
			if not Success then
				LayoutCoreErrorsModule.report("fontPreload", Result, { source = "LayoutCore.preloadFonts", face = Face })
				LayoutCore.warning(`preloadFonts: the face {Face} failed to load: {tostring(Result)}`, { face = tostring(Face) })
			end
			Count -= 1
			
			if Count == 0 then
				Signal2(true)
			end
		end)
	end
	return Signal
end