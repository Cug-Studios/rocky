package rocky.commands;

class HelpCommand extends Command {
    public function new() {
        super('help', 'HELP', null, args -> {
            Sys.println('- ' + this.displayName + ' -');

            for (key=>value in Command.commands) {
                if (key == this.id || value?.doc == null) continue;

                Sys.println(value.doc);
            }
        });
    }
}