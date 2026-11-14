package rocky.commands;

import haxe.io.Path;
import sys.FileSystem;

class RebuildCommand extends Command {
    public function new() {
        super('rebuild', 'REBUILD DEPENDENCY', 'rebuild <dependency> <target> <release | debug | final> - Rebuilds a dependency for the current project.', args -> {
            Sys.println('- ' + this.displayName + ' -');

            // TODO: Glue code: DO THIS LATER!
            #if tako
            if (args[0] == 'tako') {
                var oldCwd = Main.cwd;
                Sys.command('cd $whereverTakoIs');
                Sys.command('cmake --build build --config Release');
                Sys.command('copy $theDllPath $oldCwd/$dllFileName');
                Sys.command('cd $oldCwd');
            }
            #end
        });
    }
}