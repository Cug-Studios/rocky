package rocky.commands;

import haxe.io.Path;
import sys.io.File;
import sys.FileSystem;
using StringTools;

class CreateProjectCommand extends Command {
    public function new() {
        super('create', 'CREATE PROJECT', 'create <name> - Creates a Rocky project.', args -> {
            Sys.println('- ${this.displayName} -');

            final cwd = StringTools.replace(Path.removeTrailingSlashes(Run.cwd), '\\', '/');
            final projectName = (args[1] ?? '"MyProject"').replace('"', '').replace('\'', '');
            final projectPath = cwd + '/' + projectName + '/Project.hx';
            FileSystem.createDirectory(Path.directory(projectPath));
            File.saveContent(projectPath, 'package;\n\nclass Project extends rocky.Project {\n  static function main() {\n    new Project();\n  }\n\n  public function new() {\n    super();\n  }\n}');
            File.saveContent(Path.directory(projectPath) + '/build.hxml', '# Source Folders\n-cp src\n-cp .\n\n# Haxelibs\n-lib rocky\n\n# Defines\n-D DEV_TOOLS\n\n# Build Settings\n--interp\n\n# Extra Stuff\n# You can put basically anything you want here, like app icon stuff, or whatever.');
            File.saveContent(Path.directory(projectPath) + '/.gitignore', '/.haxelib\n/project');

            Sys.println('Created project "${projectName}" at: $cwd/projectName');
        });
    }
}