import org.gradle.internal.extensions.core.extra

val compileSdkVersion by extra(34)
val minSdkVersion by extra(21)
val targetSdkVersion by extra(34)
val ndkVersion by extra("29.0.14206865")
val compileSdkVersion by extra("android-37.0")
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
    project.evaluationDependsOn(":app")
}

tasks.register<Delete>("clean") {
    delete(rootProject.layout.buildDirectory)
}
