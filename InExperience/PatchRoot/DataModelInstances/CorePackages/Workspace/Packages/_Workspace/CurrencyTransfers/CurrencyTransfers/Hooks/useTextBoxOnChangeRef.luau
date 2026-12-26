-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.8ms ]]

local CurrencyTransfers = script:FindFirstAncestor("CurrencyTransfers")
local ReactModule = require(CurrencyTransfers.Parent.React)
local GetFFlagCurrencyTransferFixTextBoxInputModule = require(CurrencyTransfers.Flags.GetFFlagCurrencyTransferFixTextBoxInput)

return function(Callback1, Callback)
	-- upvalues: ReactModule (copy), GetFFlagCurrencyTransferFixTextBoxInputModule (copy)
	local UseRefResult = ReactModule.useRef(nil)
	local UseRefResult1 = ReactModule.useRef(false)
	
	return ReactModule.useCallback(function(TextBox)
		-- upvalues: UseRefResult (copy), GetFFlagCurrencyTransferFixTextBoxInputModule (upval), UseRefResult1 (copy), Callback1 (copy), Callback (copy)
		if UseRefResult.current then
			for _, Connection in ipairs(UseRefResult.current) do
				Connection:Disconnect()
			end
			UseRefResult.current = nil
		end
		if TextBox then
			local List = {}
			table.insert(List, TextBox:GetPropertyChangedSignal("Text"):Connect(function()
				-- upvalues: TextBox (copy), GetFFlagCurrencyTransferFixTextBoxInputModule (upval), UseRefResult1 (upval), Callback1 (upval)
				local Text: string = TextBox.Text
				local D = Text:gsub("%D", "")
				
				if D ~= Text then
					TextBox.Text = D
				end
				if not GetFFlagCurrencyTransferFixTextBoxInputModule() or not UseRefResult1.current or D ~= "" then
					Callback1((tonumber(D)))
				end
			end))
			
			if Callback then
				table.insert(List, TextBox.Focused:Connect(function()
					-- upvalues: GetFFlagCurrencyTransferFixTextBoxInputModule (upval), TextBox (copy), UseRefResult1 (upval), Callback (upval)
					if GetFFlagCurrencyTransferFixTextBoxInputModule() then
						TextBox.CursorPosition = #TextBox.Text + 1
						UseRefResult1.current = true
						task.delay(0.1, function()
							-- upvalues: UseRefResult1 (upval)
							UseRefResult1.current = false
						end)
					end
					Callback(true, false)
				end))
				table.insert(List, TextBox.FocusLost:Connect(function(EnterPressed)
					-- upvalues: Callback (upval)
					Callback(false, EnterPressed)
				end))
			end
			UseRefResult.current = List
		end
	end, { Callback1, Callback })
end