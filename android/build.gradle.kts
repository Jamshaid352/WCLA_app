allprojects {
    repositories {
        google()
        mavenCentral()
    }
}

val newBuildDir: java.io.File =
    System.getenv("LOCALAPPDATA")?.let {
        java.io.File(it, "WCLAFlutterBuild/android")
    } ?: rootProject.layout.buildDirectory.dir("../../build").get().asFile
rootProject.layout.buildDirectory.set(newBuildDir)

subprojects {
    project.layout.buildDirectory.set(newBuildDir.resolve(project.name))
}
subprojects {
    project.evaluationDependsOn(":app")
}

tasks.register<Delete>("clean") {
    delete(rootProject.layout.buildDirectory)
}
