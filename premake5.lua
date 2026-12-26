include "Dependencies.lua"

workspace "Chesnut"
	architecture "x64"
	startproject "ChesnutEditor"

	configurations
	{
		"Debug",
		"Release",
		"Dist"
	}

outputdir = "%{cfg.buildcfg}-%{cfg.system}-%{cfg.architecture}"

group "Dependencies"
group ""

group "Core"
	include "Chesnut/premake5.lua"
group ""

group "Tools"
	include "ChesnutEditor/premake5.lua"
group ""

group "Misc"
	include "Sandbox/premake5.lua"
group ""