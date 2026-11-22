package rocky.commands;

import haxe.io.Path;
import sys.io.File;
import sys.FileSystem;
using StringTools;

class CreateProjectCommand extends Command {
    public static inline final defaultProject:String = "package;\n\nimport rocky.Project as RockyProject;\nimport rocky.AppConfig;\nimport rocky.Library;\n\nclass Project extends RockyProject\n{\n  public function getAppConfig():AppConfig\n  {\n    var config:AppConfig = {};\n    config.name = \"A Game\";\n    config.description = \"A Game\";\n    config.version = \"1.0.0.0000\";\n\n    config.mainClass = 'Main';\n\n    config.packageId = \"com.cugstudios.agame\";\n    config.company = \"Cug Studios\";\n\n    return config;\n  }\n\n  public function getLibraries():Array<Library>\n  {\n    var list:Array<Library> = [];\n\n    // ----- Add libraries here! -----\n    list.push(Haxelib('rocky'));\n    // list.push(Git('tako', {url: \"https://github.com/Cug-Studios/tako\", ref: \"main\"}));\n    // list.push(Git('ample', {url: \"https://github.com/Cug-Studios/ample\", ref: \"main\"}));\n\n    return list;\n  }\n\n  public function onPrebuild():Void\n  {\n    trace('Prebuild!');\n  }\n\n  public function onPostbuild():Void\n  {\n    trace('Postbuild!');\n  }\n}";

    public function new() {
        super('create', 'CREATE PROJECT', 'create <name> - Creates a Rocky project.', args -> {
            Sys.println('- ${this.displayName} -');

            final cwd = StringTools.replace(Path.removeTrailingSlashes(Run.cwd), '\\', '/');
            final projectName = (args[1] ?? '"MyProject"').replace('"', '').replace('\'', '');
            final projectPath = cwd + '/' + projectName + '/Project.hx';
            FileSystem.createDirectory(Path.directory(projectPath));
            File.saveContent(projectPath, defaultProject);
            File.saveContent(Path.directory(projectPath) + '/build.hxml', '# Source Folders\n-cp src\n-cp .\n\n# Haxelibs\n-lib rocky\n\n# Defines\n-D DEV_TOOLS\n\n# Build Settings\n--interp\n\n# Extra Stuff\n# You can put basically anything you want here, like app icon stuff, or whatever.');
            File.saveContent(Path.directory(projectPath) + '/.gitignore', '/.haxelib\n/project');

            Sys.println('Created project "${projectName}" at: $cwd/projectName');
        });
    }
}