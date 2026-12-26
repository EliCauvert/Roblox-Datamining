-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.3ms ]]

local ReactModule = require(script:FindFirstAncestor("AppBlox").Parent.React)
local _ = require(script.Parent.Parent.Types)

return function(p1, HeaderContainer, Vector, Vector1)
	-- upvalues: ReactModule (copy)
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: p1 (copy)
		local List = {}
		
		for Key, Value in p1 do
			table.insert(List, {
				index = Value.portraitLayoutOrder + 1,
				renderComponent = Value.renderComponent,
				showCornerGradient = Value.showCornerGradient,
				useSelectionBumper = Value.useSelectionBumper,
				key = Key
			})
		end
		table.sort(List, function(A, B): boolean
			return not B.index or (if A.index then A.index <= B.index else false)
		end)
		
		return List
	end, { p1 })
	
	return (ReactModule.useMemo(function()
		-- upvalues: UseMemoResult (copy), ReactModule (upval), Vector (copy), Vector1 (copy), HeaderContainer (copy)
		local Copy = table.clone(UseMemoResult)
		table.insert(Copy, 1, {
			index = 1,
			key = "Header",
			showCornerGradient = true,
			renderComponent = function()
				-- upvalues: ReactModule (upval), Vector (upval), Vector1 (upval), HeaderContainer (upval)
				return ReactModule.createElement("Frame", {
					BackgroundTransparency = 1,
					Size = UDim2.new(1, 0, 0, Vector.Y - Vector1.Y * 2)
				}, {
					Layout = ReactModule.createElement("UIListLayout", { VerticalAlignment = Enum.VerticalAlignment.Bottom }),
					HeaderContainer = HeaderContainer
				})
			end
		})
		
		return Copy
	end, { UseMemoResult, HeaderContainer, Vector.Y, Vector1.Y }))
end