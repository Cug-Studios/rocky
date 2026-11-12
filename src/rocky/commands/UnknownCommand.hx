package rocky.commands;

class UnknownCommand extends Command {
    public function new() {
        super('unknown', 'UNKNOWN', null, args -> {
            Sys.println('Unknown command. Run `haxelib run rocky help` to get a list of all commands.');
        });
    }
}