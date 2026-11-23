package;

import rocky.Project as RockyProject;
import rocky.AppConfig;
import rocky.Library;
import rocky.Define;

class Project extends RockyProject
{
  static function main()
  {
    RockyProject.main();
  }

  public override function getAppConfig():AppConfig
  {
    var config:AppConfig = {};
    config.name = "MichiDisgustO";
    config.description = "A game, not created by MichiDisgustO, whatsoever.";
    config.version = "1.0.0.0000";

    config.mainClass = 'Main';

    config.packageId = "com.yourcompany.michidisgusto";
    config.company = "Your Company";

    return config;
  }

  public override function getLibraries():LibraryList
  {
    var list = new LibraryList();

    // ----- Add libraries here! -----
    list.push(Haxelib('rocky'));
    list.push(Haxelib('hxcpp'));
    // list.push(Git('tako', {url: "https://github.com/Cug-Studios/tako", ref: "main"}));
    // list.push(Git('ample', {url: "https://github.com/Cug-Studios/ample", ref: "main"}));

    // Excludes hxcpp from the build if you aren't on a C++ target.
    if (language != 'cpp')
      list.exclude('hxcpp');

    return list;
  }

  public override function getDefines():Array<Define>
  {
    var list:Array<Define> = [];

    // ----- Add defines here! -----
    list.push({name: 'DEVELOPER_BUILD'});
    list.push({name: 'CURRENT_DATE', value: Date.now().toString()});

    return list;
  }

  public override function getFlags():Array<String>
  {
    var list:Array<String> = [];

    // ----- Add compiler flags here! -----
    //list.push('-dce no');

    return list;
  }

  public override function onPrebuild():Void
  {
    trace('Prebuild!');
  }

  public override function onPostbuild():Void
  {
    trace('Postbuild!');
  }
}
