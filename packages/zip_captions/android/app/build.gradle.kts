import com.android.build.api.artifact.SingleArtifact
import java.io.File
import java.util.Properties
import javax.xml.parsers.DocumentBuilderFactory
import org.w3c.dom.Element

plugins {
    id("com.android.application")
    id("kotlin-android")
    // The Flutter Gradle Plugin must be applied after the Android and Kotlin Gradle plugins.
    id("dev.flutter.flutter-gradle-plugin")
}

// The upload-key properties file is read only from an environment variable, so
// no path or credential is ever stored in this repository. It is loaded only
// when the variable names an existing file; the release guard below fails the
// build when it is missing.
val uploadKeyPropertiesPath: String? =
    System.getenv("ZIP_CAPTIONS_UPLOAD_KEY_PROPERTIES")?.takeIf { it.isNotBlank() }
val uploadKeyProperties = Properties()
val uploadKeyPropertiesFile: File? =
    uploadKeyPropertiesPath?.let { File(it) }
if (uploadKeyPropertiesFile?.exists() == true) {
    uploadKeyPropertiesFile.inputStream().use { uploadKeyProperties.load(it) }
}

android {
    namespace = "app.zipcaptions.captions"
    compileSdk = flutter.compileSdkVersion
    ndkVersion = flutter.ndkVersion

    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_17
        targetCompatibility = JavaVersion.VERSION_17
    }

    kotlinOptions {
        jvmTarget = JavaVersion.VERSION_17.toString()
    }

    defaultConfig {
        // TODO: Specify your own unique Application ID (https://developer.android.com/studio/build/application-id.html).
        applicationId = "app.zipcaptions.captions"
        // You can update the following values to match your application needs.
        // For more information, see: https://flutter.dev/to/review-gradle-config.
        // Android 13 (API 33) captioning floor (NFR-U11-AND-01, Amendment 03 D-1).
        minSdk = 33
        targetSdk = flutter.targetSdkVersion
        versionCode = flutter.versionCode
        versionName = flutter.versionName
        // Patrol app tests (Unit 14). Used by the androidTest APK only.
        testInstrumentationRunner = "pl.leancode.patrol.PatrolJUnitRunner"
        testInstrumentationRunnerArguments["clearPackageData"] = "true"
    }

    // Each test runs in its own process with cleared app data.
    testOptions {
        execution = "ANDROIDX_TEST_ORCHESTRATOR"
    }

    signingConfigs {
        create("release") {
            keyAlias = uploadKeyProperties.getProperty("keyAlias")
            keyPassword = uploadKeyProperties.getProperty("keyPassword")
            storeFile =
                uploadKeyProperties.getProperty("storeFile")?.let { file(it) }
            storePassword = uploadKeyProperties.getProperty("storePassword")
        }
    }

    buildTypes {
        release {
            signingConfig = signingConfigs.getByName("release")
        }
    }
}

flutter {
    source = "../.."
}

dependencies {
    androidTestUtil("androidx.test:orchestrator:1.6.1")
}

// NFR-U11-AND-04 (amended): every release build checks the merged manifest
// against the allow-list, using the AGP variant API rather than a hard-coded
// intermediates path.
val allowedReleasePermissions =
    setOf(
        "android.permission.RECORD_AUDIO",
        // Unit 15: the model download and joining a broadcast.
        "android.permission.INTERNET",
        "android.permission.USE_BIOMETRIC",
        "android.permission.USE_FINGERPRINT",
        "android.permission.MODIFY_AUDIO_SETTINGS",
        "android.permission.BLUETOOTH",
        "app.zipcaptions.captions.DYNAMIC_RECEIVER_NOT_EXPORTED_PERMISSION",
    )

androidComponents {
    onVariants(selector().withBuildType("release")) { variant ->
        val mergedManifestProvider =
            variant.artifacts.get(SingleArtifact.MERGED_MANIFEST)
        val checkTask =
            tasks.register("checkReleaseManifestPermissions") {
                val manifestFile = mergedManifestProvider
                // Read the merged manifest so Gradle runs the merge first.
                inputs.file(manifestFile)
                val allowList = allowedReleasePermissions
                doLast {
                    val file = manifestFile.get().asFile
                    val androidNamespace =
                        "http://schemas.android.com/apk/res/android"
                    val factory = DocumentBuilderFactory.newInstance()
                    factory.isNamespaceAware = true
                    val builder = factory.newDocumentBuilder()
                    val document = builder.parse(file)
                    val declared = mutableSetOf<String>()
                    for (tag in listOf("uses-permission", "uses-permission-sdk-23")) {
                        val nodes = document.getElementsByTagName(tag)
                        for (i in 0 until nodes.length) {
                            val element = nodes.item(i) as Element
                            val name =
                                element.getAttributeNS(androidNamespace, "name")
                            if (name.isNotEmpty()) declared.add(name)
                        }
                    }
                    val outside = declared.filterNot { it in allowList }.sorted()
                    if (outside.isNotEmpty()) {
                        throw GradleException(
                            "Release manifest declares permissions outside the " +
                                "allow-list: " + outside.joinToString(", "),
                        )
                    }
                }
            }
        // Every release packaging task of this variant runs the guard first.
        // The names are the AGP 8.11 task list for this variant: the assemble
        // lifecycle task and every "package<...>Release" task, including the
        // APK (packageRelease) and the bundle (packageReleaseBundle).
        setOf("assembleRelease", "bundleRelease").forEach { name ->
            tasks.matching { it.name == name }.configureEach {
                dependsOn(checkTask)
            }
        }
        tasks.matching { it.name.startsWith("package") && it.name.endsWith("Release") }
            .configureEach {
                dependsOn(checkTask)
            }
    }
}

// NFR-U11-AND-03 (amended): fail closed. Any task that packages the release
// variant refuses to run unless the upload-key properties file is present and
// complete. The messages name only the variable or the missing key names.
gradle.taskGraph.whenReady {
    val packagingTasks =
        allTasks.filter { task ->
            val name = task.name
            name == "bundleRelease" ||
                name == "assembleRelease" ||
                Regex("^package.*Release$").matches(name) ||
                Regex("^sign.*Release$").matches(name)
        }
    if (packagingTasks.isEmpty()) return@whenReady

    val path = uploadKeyPropertiesPath
    if (path == null) {
        throw GradleException(
            "Release signing: set ZIP_CAPTIONS_UPLOAD_KEY_PROPERTIES to the " +
                "absolute path of the upload-key properties file.",
        )
    }
    val propertiesFile = File(path)
    if (!propertiesFile.exists()) {
        throw GradleException(
            "Release signing: the file named by " +
                "ZIP_CAPTIONS_UPLOAD_KEY_PROPERTIES does not exist.",
        )
    }
    val requiredKeys =
        listOf("keyAlias", "keyPassword", "storeFile", "storePassword")
    val missingKeys =
        requiredKeys.filter { uploadKeyProperties.getProperty(it).isNullOrBlank() }
    if (missingKeys.isNotEmpty()) {
        throw GradleException(
            "Release signing: the properties file is missing: " +
                missingKeys.joinToString(", ") + ".",
        )
    }
    val storeFile = uploadKeyProperties.getProperty("storeFile")?.let { file(it) }
    if (storeFile == null || !storeFile.exists()) {
        throw GradleException(
            "Release signing: storeFile in the properties file does not exist.",
        )
    }
}
