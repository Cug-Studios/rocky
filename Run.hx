package;

import rocky.Command;

class Run {
    public static var args = Sys.args();
    public static var cwd = args.pop();

    public static function initCommands() {
        new rocky.commands.UnknownCommand();

        new rocky.commands.AliasCommand();

        new rocky.commands.BuildCommand();
        new rocky.commands.BuildCommand.TestCommand();
        new rocky.commands.CreateProjectCommand();
        new rocky.commands.RebuildCommand();

        // Always initialise this one last!
        new rocky.commands.HelpCommand();
    }

    public static function main() {
        initCommands();

        Sys.println('----- ROCKY CLI -----');
        final commandId:String = args[0] ?? 'unknown';
        var cmd = Command.commands.get(Command.commands.exists(commandId) ? commandId : 'unknown');
        cmd.run(args);
    }
}