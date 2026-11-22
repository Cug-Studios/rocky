package;

class Project extends rocky.Project {
  static function main() {
    new Project();
  }

  public function new() {
    super();

    id = 'My ID';
    trace(id);
  }
}