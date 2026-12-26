-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

return function()
	local Tbl = {}
	local CurrentThreads = {}
	
	return {
		Event = {
			Connect = function(_, p1)
				-- upvalues: Tbl (copy)
				local T = {}
				
				function T.Disconnect()
					-- upvalues: Tbl (upval), T (copy)
					Tbl[T] = nil
				end
				
				Tbl[T] = p1
				
				return T
			end,
			Wait = function()
				-- upvalues: CurrentThreads (ref)
				table.insert(CurrentThreads, coroutine.running())
				
				return coroutine.yield()
			end
		},
		Fire = function(_, ...)
			-- upvalues: Tbl (copy), CurrentThreads (ref)
			for _, Value in table.clone(Tbl) do
				task.spawn(Value, ...)
			end
			local Callbacks = CurrentThreads
			CurrentThreads = {}
			
			for _, Callback in Callbacks do
				task.spawn(Callback, ...)
			end
		end
	}
end