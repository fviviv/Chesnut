project "Chesnut"
	kind "StaticLib"
	language "C++"
	cppdialect "C++20"
	staticruntime "On"

	targetdir ("bin/" .. outputdir .. "/%{prj.name}")
	objdir ("bin-int/" .. outputdir .. "/%{prj.name}")

	pchheader "chespch.h"
	pchsource "src/chespch.cpp"

	files
	{
		"%{prj.name}/src/**.h",
		"%{prj.name}/src/**.cpp"
	}

	includedirs
	{
		"src"
	}

	links 
	{
	}

	filter "system:windows"
		systemversion "latest"

		defines
		{
		}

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