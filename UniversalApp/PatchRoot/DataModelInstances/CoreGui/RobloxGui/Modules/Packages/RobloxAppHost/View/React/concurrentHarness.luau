local Parent = script:FindFirstAncestor("RobloxAppHost").Parent
local ReactRobloxModule = require(Parent.ReactRoblox)
local Document = require(Parent.Dev.ReactTestingLibrary).document

return function(Callback)
	-- upvalues: ReactRobloxModule (copy), Document (copy)
	local List = {}
	
	local function _()
		-- upvalues: ReactRobloxModule (upval)
		ReactRobloxModule.act(function() end)
	end
	
	return {
		mount = function(p1)
			-- upvalues: Document (upval), ReactRobloxModule (upval), List (copy), Callback (copy)
			local Folder = Instance.new("Folder")
			Folder.Parent = Document
			local Root = ReactRobloxModule.createRoot(Folder)
			local Value = nil
			Value = {
				container = Folder,
				unmount = function()
					-- upvalues: List (upval), Value (ref), Callback (upval), Root (copy), ReactRobloxModule (upval), Folder (copy)
					local FoundIndex: number? = table.find(List, Value)
					
					if FoundIndex ~= nil then
						table.remove(List, FoundIndex)
						Callback(function()
							-- upvalues: Root (upval)
							Root:unmount()
						end)
						ReactRobloxModule.act(function() end)
						Folder:Destroy()
						
						return
					end
				end
			}
			table.insert(List, Value)
			Callback(function()
				-- upvalues: Root (copy), p1 (copy)
				Root:render(p1)
			end)
			ReactRobloxModule.act(function() end)
			
			return Value
		end,
		stepFrame = function()
			-- upvalues: Callback (copy), ReactRobloxModule (upval)
			Callback(function()
				task.wait()
			end)
			ReactRobloxModule.act(function() end)
		end,
		settle = function(p1)
			-- upvalues: Callback (copy), ReactRobloxModule (upval)
			local Success, Result = pcall(p1)
			
			for _ = 1, 600 do
				if Success then return end
				Callback(function()
					task.wait()
				end)
				ReactRobloxModule.act(function() end)
				Success, Result = pcall(p1)
			end
			if not Success then
				error(Result, 0)
			end
		end,
		cleanup = function()
			-- upvalues: List (copy)
			for _, value in table.clone(List) do
				value.unmount()
			end
		end
	}
end