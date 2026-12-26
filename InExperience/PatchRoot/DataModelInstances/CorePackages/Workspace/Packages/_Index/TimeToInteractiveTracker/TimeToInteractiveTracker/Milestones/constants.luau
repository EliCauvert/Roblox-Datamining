-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local _ = require(script.Parent.types)

return {
	RenderStarted = "RenderStarted",
	SurfaceMounted = "SurfaceMounted",
	FunctionallyReady = "FunctionallyReady",
	SurfaceReady = "SurfaceReady",
	NavigationCommitted = "NavigationCommitted",
	PrimaryDataStarted = {
		Name = "PrimaryDataStarted",
		Subphase = {
			NetworkQueue = "NetworkQueue",
			NetworkFetch = "NetworkFetch",
			ResponseReceived = "ResponseReceived"
		}
	},
	PrimaryDataReady = {
		Name = "PrimaryDataReady",
		Subphase = {
			NetworkQueue = "NetworkQueue",
			NetworkFetch = "NetworkFetch",
			ResponseReceived = "ResponseReceived"
		}
	},
	DataProcessingStarted = {
		Name = "DataProcessingStarted",
		Subphase = {
			Decode = "Decode",
			DataUpdate = "DataUpdate",
			TreeBuild = "TreeBuild"
		}
	},
	DataProcessingCompleted = {
		Name = "DataProcessingCompleted",
		Subphase = {
			Decode = "Decode",
			DataUpdate = "DataUpdate",
			TreeBuild = "TreeBuild"
		}
	}
}