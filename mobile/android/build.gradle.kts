allprojects {
    repositories {
        google()
        mavenCentral()
    }
}

val newBuildDir: Directory =
    rootProject.layout.buildDirectory
        .dir("../../build")
        .get()
rootProject.layout.buildDirectory.value(newBuildDir)

subprojects {
    val newSubprojectBuildDir: Directory = newBuildDir.dir(project.name)
    project.layout.buildDirectory.value(newSubprojectBuildDir)
}
subprojects {
    // Flutter copies the app's custom build type into libraries, including its
    // shrinking flag. Keep library classes until the app's R8 sees all callers.
    afterEvaluate {
        extensions.findByType<com.android.build.gradle.LibraryExtension>()
            ?.buildTypes?.findByName("localEvent")?.isMinifyEnabled = false
    }
    project.evaluationDependsOn(":app")
}

tasks.register<Delete>("clean") {
    delete(rootProject.layout.buildDirectory)
}
