package;

import rocky.Project as RockyProject;
import rocky.AppConfig;
import rocky.Library;

class Project extends RockyProject
{
  public function getAppConfig():AppConfig
  {
    var config:AppConfig = {};
    config.name = "A Game";
    config.description = "A Game";
    config.version = "1.0.0.0000";

    config.mainClass = 'Main';

    config.packageId = "com.cugstudios.agame";
    config.company = "Cug Studios";

    return config;
  }

  public function getLibraries():Array<Library>
  {
    var list:Array<Library> = [];

    // ----- Add libraries here! -----
    list.push(Haxelib('rocky'));
    // list.push(Git('tako', {url: "https://github.com/Cug-Studios/tako", ref: "main"}));
    // list.push(Git('ample', {url: "https://github.com/Cug-Studios/ample", ref: "main"}));

    return list;
  }

  public function onPrebuild():Void
  {
    trace('Prebuild!');
  }

  public function onPostbuild():Void
  {
    trace('Postbuild!');
  }
}
