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
