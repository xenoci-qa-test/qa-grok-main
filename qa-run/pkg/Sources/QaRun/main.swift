import ArgumentParser
@main
struct QaRun: ParsableCommand {
    @Option var name = "qa"
    func run() { print("hello \(name)") }
}
