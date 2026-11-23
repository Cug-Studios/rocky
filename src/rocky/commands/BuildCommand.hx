package rocky.commands;

import sys.io.File;
import haxe.io.Path;
import sys.FileSystem;

// See BuildCommand! This class only exists to tell the help menu that it exists.
class TestCommand extends BuildCommand
{
  public function new()
  {
    super('test');
    this.doc = 'test <target> <release | debug | final> <additional hxml code> - Builds and runs an executable for the current project.';
  }
}

class BuildCommand extends Command
{
  public static var customTargetInterface:Array<Array<String>->Void> = [];

  public function new(n:String = 'build')
  {
    super(n, 'BUILD PROJECT', '$n <target> <release | debug | final> <additional hxml code> - Builds an executable for the current project.', args ->
    {
      Sys.println('- ' + this.displayName + ' -');

      if (args.length < 2)
      {
        Sys.println("You didn't add a target [windows, mac, linux, ios, android, emscripten] to build from.");
        return;
      }

      final path = StringTools.replace(Path.removeTrailingSlashes(Run.cwd), '\\', '/');
      if (FileSystem.exists('$path/Project.hx'))
      {
        Sys.command('cd $path');

        var installLibs = function() {
          if (FileSystem.exists('$path/hmm.json'))
          {
            if (Sys.command('hmm-rs install') != 0)
            {
              if (Sys.command('hmm install') != 0)
              {
                Sys.println("No HMM or HMM-RS found! Using base Haxelib...");
                Sys.command('haxe -cp src -cp . -lib rocky -main Project -D mode=1 --interp');
              }
            }
          }
          else
          {
            Sys.println("No HMM or HMM-RS configuration found! Using base Haxelib...");
            Sys.command('haxe -cp src -cp . -lib rocky -main Project -D mode=1 --interp');
          }
        }
        installLibs();

        if (!FileSystem.exists('.haxelib/rocky'))
        {
          Sys.println("Rocky hasn't been installed. Installing from GitHub...");
          
          if (Sys.command('haxelib git rocky https://github.com/Cug-Studios/rocky') != 0)
            Sys.println('\nCouldn\'t install rocky, is your Internet connection working?');
        }

        // Get the main class's name
        Sys.command('haxe -cp src -cp . -lib rocky -main Project -D mode=0 --interp');
        final mainClass:String = File.getContent('_____mainClass_____.txt'); // Load this from project file.
        FileSystem.deleteFile('_____mainClass_____.txt');

        final buildMode:String = args.length > 2 ? args[2].substr(1) : 'release';

        var hxmlCode:String = '-lib rocky\n-cp src\n-cp .\n-main $mainClass';
        if (!FileSystem.exists('project/${args[1]}'))
          FileSystem.createDirectory('project/${args[1]}/export/${buildMode}/bin');

        File.saveContent('project/${args[1]}/.gitignore', '/export');

        switch (args[1])
        {
          case 'windows' | 'mac' | 'linux' | 'ios' | 'android' | 'cpp':
            hxmlCode += '\n--cpp project/${args[1]}/export/${buildMode}/bin';

          case 'hl':
            hxmlCode += '\n-hl project/${args[1]}/export/${buildMode}/bin/hlboot.dat';

          case 'hlc':
            hxmlCode += '\n-hl project/${args[1]}/export/${buildMode}/bin/$mainClass.c';

          case 'interp' | 'eval':
            hxmlCode += '\n--interp';

          default:
            if (customTargetInterface.length == 0)
            {
              Sys.println('No valid build target found.');
            }
            else
            {
              for (f in customTargetInterface)
                f(args);
            }
        }

        Sys.println('Building project...\n');
        // Ask the Haxe compiler nicely to build your game.
        // Sys.command("haxe project/$target/build-$target-$mode.hxml");

        hxmlCode += (args[2] == '-debug' ? '\n--debug' : '') + '\n' + Std.string([for (i => a in args) if (i > 2) a]).substr(1, -1);

        File.saveContent('project/${args[1]}/build.hxml', hxmlCode);

        // Add defines
        var argsAsString = '';
        for (a in args)
        {
          argsAsString += '${a},';
        }
        argsAsString = argsAsString.substr(0, -1);
        Sys.command('haxe -cp src -cp . -lib rocky -main Project -D mode=2 -D rockyArgs=${argsAsString} --interp');

        var targetArgs:Array<String> = ['project/${args[1]}/build.hxml'];
        Sys.command('haxe', targetArgs);

        #if tako
        tako.internal.tools.TakoTools.copyBinaries('project/${args[1]}/export/${buildMode}/bin');
        Sys.println('Copying Tako binaries...');
        #end

        if (args[0] == 'test')
        {
          final slash = Sys.systemName() == 'Windows' ? '\\' : '/';

          switch (args[1])
          {
            case 'html5' | 'web':
              Sys.command('./project/${args[1]}/export/${buildMode}/bin/index.html');

            case 'windows' | 'mac' | 'linux' | 'ios' | 'android' | 'cpp':
              // To hell with Windows file paths!
              Sys.command('.${slash}project${slash}${args[1]}${slash}export${slash}${buildMode}${slash}bin${slash}$mainClass${buildMode == 'debug' ? '-debug' : ''}${Sys.systemName() == 'Windows' ? '.exe' : Sys.systemName() == 'Mac' ? '.app' : ''}');

            case 'hl':
              for (f in FileSystem.readDirectory(Sys.getEnv('HASHLINK'))) {
                if (f == 'include')
                  continue;

                var savedF = f;
                if (savedF == 'hl.exe')
                  savedF = '$mainClass.exe';

                File.saveBytes('project/${args[1]}/export/${buildMode}/bin/$savedF', File.getBytes(Sys.getEnv('HASHLINK') + '/$f'));
              }
              Sys.command('cd project/${args[1]}/export/${buildMode}/bin');
              Sys.command('.${slash}$mainClass.exe');
              Sys.command('cd ${Run.cwd}');

            case 'hlc':
              Sys.command('.${slash}project${slash}${args[1]}${slash}export${slash}${buildMode}${slash}bin${slash}$mainClass${buildMode == 'debug' ? '-debug' : ''}.exe');
          }
        }
      }
      else
      {
        Sys.println('[ERROR] No file found in directory: "${path}/Project.hx"!');
      }
    });
  }
}
