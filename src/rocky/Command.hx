package rocky;

class Command {
    public static var commands:Map<String, Command> = [];

    public var id:String = 'unknown';
    public var displayName:String = 'UNKNOWN';
    public var doc:Null<String>;
    public var run:Array<String>->Void = array -> {};

    public function new(id:String, displayName:String, doc:Null<String>, run:Array<String>->Void) {
        this.id = id;
        this.displayName = displayName;
        this.doc = doc;
        this.run = run;

        commands.set(this.id, this);
    }
}