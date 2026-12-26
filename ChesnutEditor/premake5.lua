project "ChesnutEditor"
	kind "ConsoleApp"
	language "C++"
	cppdialect "C++20"
	staticruntime "On"

	targetdir ("bin/" .. outputdir .. "/%{prj.name}")
	objdir ("bin-int/" .. outputdir .. "/%{prj.name}")

	files
	{
		"src/**.h",
		"src/**.cpp"
	}

	includedirs
	{
		"%{wks.location}/Chesnut/src",
	}

	links 
	{
		"Chesnut"	
	}

	filter "system:windows"
		systemversion "latest"

	filter "configurations:Debug"
		defines "CHES_DEBUG"
		runtime "Debug"
		symbols "On"

	filter "configurations:Release"
		defines "CHES_RELEASE"
		runtime "Release"
		optimize "On"

	filter "configurations:Dist"
		defines "CHES_DIST"
		runtime "Release"
		optimize "On"