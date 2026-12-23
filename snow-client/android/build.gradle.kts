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

    // Force a modern compileSdk on all Android subprojects, since some
    // third-party plugins (e.g. fluttertoast) still hardcode an old compileSdk
    // that is incompatible with their own androidx dependencies under AGP 9.
    // Registered before evaluationDependsOn below so the hook runs in time.
    afterEvaluate {
        val android = extensions.findByName("android") ?: return@afterEvaluate
        try {
            android.javaClass
                .getMethod("setCompileSdk", Int::class.javaObjectType)
                .invoke(android, 36)
        } catch (_: Throwable) {
        }
    }
}

subprojects {
    project.evaluationDependsOn(":app")
}

tasks.register<Delete>("clean") {
    delete(rootProject.layout.buildDirectory)
}
