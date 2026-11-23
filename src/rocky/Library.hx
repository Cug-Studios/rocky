package rocky;

typedef GitParams =
{
  url:String,
  ref:String,
  ?path:String
}

enum Library
{
  Haxelib(name:String, ?version:String);
  Git(name:String, params:GitParams);
  Dev(name:String, path:String);
}

class LibraryList
{
  public var list:Array<Library> = [];

  public function new()
  {
  }

  public function push(lib:Library)
  {
    list.push(lib);
  }

  public function remove(lib:Library)
  {
    list.remove(lib);
  }

  public function exclude(name:String)
  {
    if (@:privateAccess rocky.Project.isInstallingDependencies)
      return;

    for (l in list)
    {
      if (l.getParameters()[0] == name)
        list.remove(l);
    }
  }
}
