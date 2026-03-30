pluginManagement {
    repositories {
        google()
        mavenCentral()
        gradlePluginPortal()
    }
}
rootProject.name = "monorepo"

// Automatically include subprojects in standard directories
include("apps")
include("packages:shared")
include("backends")
