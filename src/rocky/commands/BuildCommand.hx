package rocky.commands;

import haxe.io.Path;
import sys.FileSystem;

class BuildCommand extends Command {
    public function new() {
        super('build', 'BUILD PROJECT', 'build <target> <release | debug | final> - Builds an executable for the current project.', args -> {
            Sys.println('- ' + this.displayName + ' -');

            final path = StringTools.replace(Path.removeTrailingSlashes(Main.cwd), '\\', '/');
            if (FileSystem.exists('$path/project/Project.hx')) {
                #if tako
                tako.internal.tools.TakoTools.copyBinaries('$path/bin/$target');
                Sys.println('Copying Tako binaries...');
                #end

                Sys.println('Building project...');
                // Ask the Haxe compiler nicely to build your game.
                // Sys.command("haxe project/$target/build-$target-$mode.hxml");
            } else {
                Sys.println('[ERROR] No file found in directory: "${path}/project/Project.hx"!');
            }
        });
    }
}