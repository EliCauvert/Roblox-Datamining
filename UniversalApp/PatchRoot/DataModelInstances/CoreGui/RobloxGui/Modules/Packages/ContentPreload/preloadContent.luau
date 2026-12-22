local GetRuntimeHostFunction = require(script:FindFirstAncestor("ContentPreload").Parent.Host.RuntimeHost).getRuntimeHost

local function _(Text: string): boolean
	return string.match(Text, "^rbxthumb://") ~= nil or string.match(Text, "^rbxasset") ~= nil
end

local _ = function(AssetFetchStatus): boolean
	return AssetFetchStatus == Enum.AssetFetchStatus.Success or (AssetFetchStatus == Enum.AssetFetchStatus.Failure or AssetFetchStatus == Enum.AssetFetchStatus.TimedOut)
end

return function(Text: string, Callback: (any) -> (), p1)
	-- upvalues: GetRuntimeHostFunction (copy)
	local Flag = false
	local Connection = nil
	local DelayResult: () -> () = nil
	
	local function _(p2)
		-- upvalues: Flag (ref), Connection (ref), DelayResult (ref), Callback (copy)
		if Flag then return end
		Flag = true
		
		if Connection then
			Connection:Disconnect()
			Connection = nil
		end
		if DelayResult then
			DelayResult()
			DelayResult = nil
		end
		if p2 ~= nil then
			Callback(p2)
		end
	end
	
	if string.match(Text, "^rbxthumb://") ~= nil or string.match(Text, "^rbxasset") ~= nil then
		if game:GetService("ContentProvider"):GetAssetFetchStatus(Text) == Enum.AssetFetchStatus.Success then
			if not Flag then
				Flag = true
				
				if Connection then
					Connection:Disconnect()
					Connection = nil
				end
				if DelayResult then
					DelayResult()
					DelayResult = nil
				end
				Callback(true)
			end
		else
			task.spawn(function()
				-- upvalues: Text (copy), Flag (ref), Connection (ref), DelayResult (ref), Callback (copy), p1 (copy), GetRuntimeHostFunction (upval)
				local ContentProvider = game:GetService("ContentProvider")
				local None = Enum.AssetFetchStatus.None
				local Image = Instance.new("ImageLabel")
				Image.Image = Text
				local Success = pcall(function()
					-- upvalues: ContentProvider (copy), Image (copy), None (ref)
					ContentProvider:PreloadAsync({ Image }, function(_, p2)
						-- upvalues: None (upval)
						None = p2
					end)
				end)
				Image:Destroy()
				
				if Success then
					if not Flag then
						local AssetFetchStatus = None
						
						if AssetFetchStatus ~= Enum.AssetFetchStatus.Success and (AssetFetchStatus ~= Enum.AssetFetchStatus.Failure and AssetFetchStatus ~= Enum.AssetFetchStatus.TimedOut) then
							Connection = ContentProvider:GetAssetFetchStatusChangedSignal(Text):Connect(function(AssetFetchStatus)
								-- upvalues: Flag (upval), Connection (upval), DelayResult (upval), Callback (upval)
								if AssetFetchStatus == Enum.AssetFetchStatus.Success or (AssetFetchStatus == Enum.AssetFetchStatus.Failure or AssetFetchStatus == Enum.AssetFetchStatus.TimedOut) then
									local IsAssetFetchStatusMatch = AssetFetchStatus == Enum.AssetFetchStatus.Success
									
									if Flag then return end
									Flag = true
									
									if Connection then
										Connection:Disconnect()
										Connection = nil
									end
									if DelayResult then
										DelayResult()
										DelayResult = nil
									end
									if IsAssetFetchStatusMatch ~= nil then
										Callback(IsAssetFetchStatusMatch)
									end
								end
							end)
							local AssetFetchStatus1 = ContentProvider:GetAssetFetchStatus(Text)
							
							if AssetFetchStatus1 == Enum.AssetFetchStatus.Success or (AssetFetchStatus1 == Enum.AssetFetchStatus.Failure or AssetFetchStatus1 == Enum.AssetFetchStatus.TimedOut) then
								local IsAssetFetchStatusMatch = AssetFetchStatus1 == Enum.AssetFetchStatus.Success
								
								if not Flag then
									Flag = true
									
									if Connection then
										Connection:Disconnect()
										Connection = nil
									end
									if DelayResult then
										DelayResult()
										DelayResult = nil
									end
									if IsAssetFetchStatusMatch ~= nil then
										Callback(IsAssetFetchStatusMatch)
									end
								end
							elseif p1 ~= nil and not Flag then
								DelayResult = GetRuntimeHostFunction().clock.delay(p1, function()
									-- upvalues: DelayResult (upval), Flag (upval), Connection (upval), Callback (upval)
									DelayResult = nil
									
									if Flag then return end
									Flag = true
									
									if Connection then
										Connection:Disconnect()
										Connection = nil
									end
									if DelayResult then
										DelayResult()
										DelayResult = nil
									end
									Callback(false)
								end)
							end
							return
						end
					end
					local IsNoneMatch = None == Enum.AssetFetchStatus.Success
					
					if not Flag then
						Flag = true
						
						if Connection then
							Connection:Disconnect()
							Connection = nil
						end
						if DelayResult then
							DelayResult()
							DelayResult = nil
						end
						if IsNoneMatch ~= nil then
							Callback(IsNoneMatch)
						end
					end
					return
				else
					if not Flag then
						Flag = true
						
						if Connection then
							Connection:Disconnect()
							Connection = nil
						end
						if DelayResult then
							DelayResult()
							DelayResult = nil
						end
						Callback(false)
					end
				end
			end)
		end
	elseif not Flag then
		Flag = true
		
		if Connection then
			Connection:Disconnect()
			Connection = nil
		end
		if DelayResult then
			DelayResult()
			DelayResult = nil
		end
		Callback(false)
	end
	return function()
		-- upvalues: Flag (ref), Connection (ref), DelayResult (ref)
		if Flag then return end
		Flag = true
		
		if Connection then
			Connection:Disconnect()
			Connection = nil
		end
		if DelayResult then
			DelayResult()
			DelayResult = nil
		end
	end
end