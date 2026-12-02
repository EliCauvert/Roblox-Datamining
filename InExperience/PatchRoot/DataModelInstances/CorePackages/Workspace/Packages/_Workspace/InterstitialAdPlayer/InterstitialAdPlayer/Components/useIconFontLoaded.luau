local InterstitialAdPlayer = script:FindFirstAncestor("InterstitialAdPlayer")
local Parent = InterstitialAdPlayer.Parent
local BuilderIconsModule = require(Parent.BuilderIcons)
local ReactModule = require(Parent.React)
local FFlagLuaAppInterstitialAdBadgeAfterFontsModule = require(InterstitialAdPlayer.Flags.FFlagLuaAppInterstitialAdBadgeAfterFonts)
local list = {
	Enum.FontWeight.Regular,
	Enum.FontWeight.Medium,
	Enum.FontWeight.Bold
}

return function(p1)
	-- upvalues: ReactModule (copy), BuilderIconsModule (copy), FFlagLuaAppInterstitialAdBadgeAfterFontsModule (copy), list (copy)
	local UseStateResult, UseStateResult2 = ReactModule.useState(false)
	ReactModule.useEffect(function()
		-- upvalues: BuilderIconsModule (upval), FFlagLuaAppInterstitialAdBadgeAfterFontsModule (upval), list (upval), UseStateResult2 (copy), p1 (copy)
		local List = {}
		
		for _, value in BuilderIconsModule.IconVariant do
			local Label = Instance.new("TextLabel")
			Label.FontFace = BuilderIconsModule.Font[value]
			Label.Text = "x"
			table.insert(List, Label)
		end
		if FFlagLuaAppInterstitialAdBadgeAfterFontsModule then
			for _, value1 in list do
				local Label = Instance.new("TextLabel")
				Label.FontFace = Font.new("rbxasset://fonts/families/BuilderSans.json", value1)
				Label.Text = "x"
				table.insert(List, Label)
			end
		end
		local Flag = true
		
		local function stopWaiting()
			-- upvalues: Flag (ref), UseStateResult2 (upval)
			if Flag then
				UseStateResult2(true)
			end
		end
		
		task.spawn(function()
			-- upvalues: p1 (upval), List (copy), Flag (ref), UseStateResult2 (upval)
			pcall(p1, List)
			
			for _, value in List do
				value:Destroy()
			end
			if Flag then
				UseStateResult2(true)
			end
		end)
		local DelayedThread = task.delay(2, stopWaiting)
		
		return function()
			-- upvalues: Flag (ref), DelayedThread (copy)
			Flag = false
			task.cancel(DelayedThread)
		end
	end, { p1 })
	
	return UseStateResult
end