package rocky.commands;

import haxe.io.Path;
import sys.FileSystem;

class BuildCommand extends Command {
    public function new() {
        super('build', 'BUILD PROJECT', 'build <target> <release | debug | final> - Builds an executable for the current project.', args -> {
            Sys.println('- ' + this.displayName + ' -');

            final path = StringTools.replace(Path.removeTrailingSlashes(Main.cwd), '\\', '/');
            if (FileSystem.exists('$path/project/Project.hx')) {
                Sys.println('Building project...');
                Sys.sleep(5);
                Sys.println('Just kidding!');
            } else {
                Sys.println('[ERROR] No file found in directory: "${path}/project/Project.hx"!');
            }
        });
    }
}