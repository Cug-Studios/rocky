package rocky.commands;

import sys.io.File;

class AliasCommand extends rocky.Command {
    public function new() {
        super('alias', 'ALIAS', 'Adds Rocky to your system PATH, allowing you to run `rocky` in the terminal.', args -> {
            final haxePath = Sys.getEnv('HAXEPATH');
            File.saveContent('$haxePath/rocky.cmd', '@haxelib --global run rocky %*');

            Sys.println('Added `rocky` to your system PATH!\nNow you can run `rocky` in your terminal.');
        });
    }
}