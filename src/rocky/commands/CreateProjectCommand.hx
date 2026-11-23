package rocky.commands;

import haxe.io.Path;
import sys.io.File;
import sys.FileSystem;

using StringTools;

class CreateProjectCommand extends Command
{
  public static inline final defaultProject:String = "package;\n\nimport rocky.Project as RockyProject;\nimport rocky.AppConfig;\nimport rocky.Library;\nimport rocky.Define;\n\nclass Project extends RockyProject\n{\n  static function main()\n  {\n    RockyProject.main();\n  }\n\n  public override function getAppConfig():AppConfig\n  {\n    var config:AppConfig = {};\n    config.name = \"A Game\";\n    config.description = \"A Game\";\n    config.version = \"1.0.0.0000\";\n\n    config.mainClass = 'Main';\n\n    config.packageId = \"com.cugstudios.agame\";\n    config.company = \"Cug Studios\";\n\n    return config;\n  }\n\n  public override function getLibraries():LibraryList\n  {\n    var list = new LibraryList();\n\n    // ----- Add libraries here! -----\n    list.push(Haxelib('rocky'));\n    list.push(Haxelib('hxcpp'));\n    // list.push(Git('tako', {url: \"https://github.com/Cug-Studios/tako\", ref: \"main\"}));\n    // list.push(Git('ample', {url: \"https://github.com/Cug-Studios/ample\", ref: \"main\"}));\n\n    // Excludes hxcpp from the build if you aren't on a C++ target.\n    if (language != 'cpp')\n      list.exclude('hxcpp');\n\n    return list;\n  }\n\n  public override function getDefines():Array<Define>\n  {\n    var list:Array<Define> = [];\n\n    // ----- Add defines here! -----\n    list.push({name: 'DEVELOPER_BUILD'});\n    list.push({name: 'CURRENT_DATE', value: Date.now().toString()});\n\n    return list;\n  }\n\n  public override function getFlags():Array<String>\n  {\n    var list:Array<String> = [];\n\n    // ----- Add compiler flags here! -----\n    //list.push('-dce no');\n\n    return list;\n  }\n\n  public override function onPrebuild():Void\n  {\n    trace('Prebuild!');\n  }\n\n  public override function onPostbuild():Void\n  {\n    trace('Postbuild!');\n  }\n}\n";
  public static inline final allmanStyleFormat:String = "{\n  \"lineEnds\": {\n    \"emptyCurly\": \"noBreak\",\n    \"leftCurly\": \"both\",\n    \"rightCurly\": \"both\",\n    \"blockCurly\": {\n      \"emptyCurly\": \"break\",\n      \"leftCurly\": \"both\",\n      \"rightCurly\": \"both\"\n    },\n    \"anonFunctionCurly\": {\n      \"emptyCurly\": \"noBreak\",\n      \"leftCurly\": \"both\",\n      \"rightCurly\": \"both\"\n    },\n    \"anonTypeCurly\": {\n      \"emptyCurly\": \"break\",\n      \"leftCurly\": \"both\",\n      \"rightCurly\": \"both\"\n    },\n    \"objectLiteralCurly\": {\n      \"emptyCurly\": \"break\",\n      \"leftCurly\": \"after\",\n      \"rightCurly\": \"both\"\n    },\n    \"typedefCurly\": {\n      \"emptyCurly\": \"break\",\n      \"leftCurly\": \"both\",\n      \"rightCurly\": \"both\"\n    }\n  },\n  \"sameLine\": {\n    \"ifElse\": \"next\",\n    \"doWhile\": \"next\",\n    \"tryBody\": \"next\",\n    \"tryCatch\": \"next\"\n  },\n  \"indentation\": {\n    \"character\": \"  \",\n    \"tabWidth\": 2\n  }\n}";

  public function new()
  {
    super('create', 'CREATE PROJECT', 'create <name> - Creates a Rocky project.', args ->
    {
      Sys.println('- ${this.displayName} -');

      final cwd = StringTools.replace(Path.removeTrailingSlashes(Run.cwd), '\\', '/');
      final projectName = (args[1] ?? '"MyProject"').replace('"', '').replace('\'', '');
      final projectPath = cwd + '/' + projectName + '/Project.hx';
      FileSystem.createDirectory(Path.directory(projectPath));
      File.saveContent(projectPath, defaultProject);
      File.saveContent(Path.directory(projectPath) + '/hxformat.json', allmanStyleFormat);
      File.saveContent(Path.directory(projectPath) + '/build.hxml',
        '# This file shouldn\'t be edited; it is used to get the Haxe Language Server working for the\n# project when Rocky\'s Visual Studio Code extension isn\'t installed.\n-cp src\n-cp .\n-lib rocky\n-D completion\n-main Main\n--interp');
      File.saveContent(Path.directory(projectPath) + '/.gitignore', '/.haxelib\n/project');
      FileSystem.createDirectory(Path.directory(projectPath) + '/src');
      File.saveContent(Path.directory(projectPath) + '/src/Main.hx',
        "package;\n\nclass Main\n{\n  static function main()\n  {\n    trace(\"Hello World!\");\n  }\n}\n");

      Sys.println('Created project "$projectName" at: $cwd/$projectName');
    });
  }
}
