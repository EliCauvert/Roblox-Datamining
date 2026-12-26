-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.3ms ]]

local ReactModule = require(script:FindFirstAncestor("Components").Parent.Parent.React)

local function OnHover()
	warn("Wrap the component using HoverContext with a HoverContext.Provider element")
end

local Context = ReactModule.createContext({ registerOnHoverCallback = OnHover, onHover = OnHover })

function useHoverContext(p1)
	-- upvalues: ReactModule (copy), Context (copy)
	local UseContextResult = ReactModule.useContext(Context)
	local UseStateResult, UseStateResult2 = ReactModule.useState(false)
	ReactModule.useEffect(function()
		-- upvalues: UseContextResult (copy), p1 (copy), UseStateResult2 (copy)
		UseContextResult.registerOnHoverCallback(p1, UseStateResult2)
	end, {})
	
	return UseStateResult, (ReactModule.useCallback(function(p2)
		-- upvalues: UseContextResult (copy), p1 (copy)
		UseContextResult.onHover(p1, p2)
	end, { p1 }))
end

function Provider(p1)
	-- upvalues: ReactModule (copy), Context (copy)
	local UseRefResult = ReactModule.useRef({})
	
	return ReactModule.createElement(Context.Provider, {
		value = {
			onHover = ReactModule.useCallback(function(p2, p3)
				-- upvalues: UseRefResult (copy)
				if not UseRefResult.current[p2] then return end
				for _, Value in UseRefResult.current[p2] do
					Value(p3)
				end
			end, {}),
			registerOnHoverCallback = ReactModule.useCallback(function(p4, p5)
				-- upvalues: UseRefResult (copy)
				local CurrentEntry = UseRefResult.current[p4]
				
				if CurrentEntry then
					table.insert(CurrentEntry, p5)
				else
					UseRefResult.current[p4] = { p5 }
				end
			end, {})
		}
	}, p1.children)
end

return { useHoverContext = useHoverContext, Provider = Provider }