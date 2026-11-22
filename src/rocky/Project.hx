package rocky;

class Project
{
  public function getAppConfig():AppConfig
  {
    var config:AppConfig = {};
    config.name = "My Project";
    config.description = "";
    config.version = "1.0.0.0000";

    config.packageId = "com.cugstudios.myproject";
    config.company = "Cug Studios";

    return config;
  }

  public function getLibraries():Array<Library>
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
