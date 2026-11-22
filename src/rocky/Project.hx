package rocky;

import sys.FileSystem;
import haxe.Json;
import sys.io.File;
import haxe.macro.Compiler;

class Project
{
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
        var l:Array<Library> = c.getLibraries();
        for (lib in l)
        {
          if (lib == null || FileSystem.exists('.haxelib/${StringTools.replace(lib.getParameters()[0], '.', ',')}'))
            continue;

          if (!FileSystem.exists('.haxelib'))
            Sys.command('haxelib newrepo');

          switch (lib)
          {
            case Haxelib(name, version):
              Sys.command('haxelib install $name ${version != null ? version : ''}');

            case Git(name, params):
              Sys.command('haxelib git $name ${params.url} ${params.ref != null ? params.ref : ''} ${params.path != null ? params.path : ''}');

            case Dev(name, path):
              Sys.command('haxelib dev $name $path');
          }
        }

      case '2':
        // Check defines.
        final rockyArgs = Compiler.getDefine('rockyArgs').split(',');
        final hxmlCode = File.getContent('project/${rockyArgs[1]}/build.hxml');
        var addToHxml:String = '\n';

        var l:Array<Library> = c.getLibraries();
        for (lib in l)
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

  public function getLibraries():Array<Library>
  {
    return [];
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
