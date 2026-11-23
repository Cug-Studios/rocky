package rocky;

import rocky.Library;
import sys.FileSystem;
import sys.io.File;
import haxe.macro.Compiler;

class Project
{
  private static var isInstallingDependencies:Bool = false;

  static function main()
  {
    var c = Type.createInstance(Type.resolveClass('Project'), []);
    final mode:String = Compiler.getDefine('mode');

    switch (mode)
    {
      case '0':
        // Create a file for Rocky to fetch.
        File.saveContent('_____mainClass_____.txt', c.getAppConfig().mainClass);

      case '1':
        isInstallingDependencies = true;

        var l:LibraryList = c.getLibraries();
        for (lib in l.list)
        {
          if (lib == null || FileSystem.exists('.haxelib/${StringTools.replace(lib.getParameters()[0], '.', ',')}'))
            continue;

          if (!FileSystem.exists('.haxelib'))
            Sys.command('haxelib newrepo');

          switch (lib)
          {
            case Haxelib(name, version):
              if (Sys.command('haxelib install $name ${version != null ? version : ''}') != 0)
                Sys.println('Couldn\'t install $name, is your Internet connection working?');

            case Git(name, params):
              if (Sys.command('haxelib git $name ${params.url} ${params.ref != null ? params.ref : ''} ${params.path != null ? params.path : ''}') != 0)
                Sys.println('Couldn\'t install $name, is your Internet connection working?');

            case Dev(name, path):
              if (Sys.command('haxelib dev $name $path') != 0)
                Sys.println('Couldn\'t install $name, is your Internet connection working?');
          }
        }

      case '2':
        // Check defines.
        final rockyArgs = Compiler.getDefine('rockyArgs').split(',');
        final hxmlCode = File.getContent('project/${rockyArgs[1]}/build.hxml');
        var addToHxml:String = '\n';

        c.target = rockyArgs[1];
        switch (c.target)
        {
          case 'interp' | 'eval':
            c.language = 'eval';

          case 'windows' | 'mac' | 'linux' | 'ios' | 'android' | 'cpp':
            c.language = 'cpp';

          case 'hl' | 'hlc':
            c.language = 'hl';
        }

        var l:LibraryList = c.getLibraries();
        for (lib in l.list)
        {
          if (lib == null || StringTools.contains(hxmlCode, "-lib " + lib.getParameters()[0]))
            continue;

          addToHxml += '-lib ${lib.getParameters()[0]}\n';
        }

        var d:Array<Define> = c.getDefines();
        for (define in d)
        {
          addToHxml += '-D ${define.name}${define.value != null ? '=${define.value}' : ''}\n';
        }

        var f:Array<String> = c.getFlags();
        for (flag in f)
        {
          addToHxml += '$flag\n';
        }

        File.saveContent('project/${rockyArgs[1]}/build.hxml', hxmlCode + addToHxml);
    }
  }

  public var target:String = '';
  public var language:String = '';

  public function new()
  {
  }

  public function getAppConfig():AppConfig
  {
    var config:AppConfig = {};
    config.name = "My Project";
    config.description = "";
    config.version = "1.0.0.0000";

    config.mainClass = 'Main';

    config.packageId = "com.cugstudios.myproject";
    config.company = "Cug Studios";

    return config;
  }

  public function getLibraries():LibraryList
  {
    return null;
  }

  public function getDefines():Array<Define>
  {
    return [];
  }

  public function getFlags():Array<String>
  {
    return [];
  }

  public function onPrebuild():Void
  {
  }

  public function onPostbuild():Void
  {
  }
}
