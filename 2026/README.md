# Advent of Code 2026 (.NET)

Requisiti: .NET SDK 10 (`dotnet --version`).

## Nuovo giorno (es. day-02)

```bash
cd 2026
mkdir day-02 && cd day-02
dotnet new console -n day-02 -o . --force
touch input input_test
```

Sostituisci poi il contenuto di `Program.cs` con lo skeleton:

```csharp
var path = args.Length > 0 ? args[0] : "input_test";
var lines = File.ReadAllLines(path);

// PART 1
{
    Console.WriteLine($"PART 1 {0}");
}

// PART 2
{
    Console.WriteLine($"PART 2 {0}");
}
```

Oppure copialo dal giorno precedente:

```bash
cp ../day-01/Program.cs .
```

## Eseguire

```bash
dotnet run              # usa input_test
dotnet run -- input     # usa l'input vero
dotnet watch run        # riesegue a ogni salvataggio
```

## Note

- `input` e `input_test` sono ignorati da git (vedi `.gitignore` nella root), così come `bin/` e `obj/`.
- Il progetto usa top-level statements: niente `Main`, `ImplicitUsings` attivo (`File`, `Linq`, ecc. disponibili senza `using`).
