package rocky.commands;

import haxe.io.Path;
import sys.io.File;
import sys.FileSystem;
using StringTools;

class CreateProjectCommand extends Command {
    public function new() {
        super('create', 'CREATE PROJECT', 'create <name> - Creates a Rocky project.', args -> {
            Sys.println('- ${this.displayName} -');

            final cwd = StringTools.replace(Path.removeTrailingSlashes(Main.cwd), '\\', '/');
            final projectName = (args[1] ?? '"MyProject"').replace('"', '').replace('\'', '');
            final projectPath = cwd + '/' + projectName + '/project/Project.hx';
            FileSystem.createDirectory(Path.directory(projectPath));
            File.saveContent(projectPath, 'package;\n\nclass Project extends rocky.Project {\n  static function main() {\n    new Project();\n  }\n\n  public function new() {\n    super();\n  }\n}');
            File.saveContent(Path.directory(projectPath) + '/../build.hxml', '# Source Folders\n-cp project\n-cp src\n\n# Haxelibs\n-lib rocky\n\n# Defines\n-D ROCKY_PROJECT_NAME=${projectName}\n\n# Build Settings\n-hl main.hl\n\n# Extra Stuff\n# You can put basically anything you want here, like app icon stuff, or whatever.');

            Sys.println('Created project "${projectName}" at: $cwd/projectName');
        });
    }
}