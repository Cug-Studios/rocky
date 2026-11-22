package;

class Main
{
  static function main()
  {
    trace("Hello World!");

    // Check for our defines from the project file.
    trace(haxe.macro.Compiler.getDefine('DEVELOPER_BUILD'));
    trace(haxe.macro.Compiler.getDefine('CURRENT_DATE'));
  }
}
