var path = args.Length > 0 ? args[0] : "input_test";
var lines = File.ReadAllLines(path);

// PART 1
{
    var ordered = from line in lines
                 select int.Parse(line) into number
                 group number by number into g
                 orderby g.Count() descending
                 select g.Key;
    var result = ordered.First()*ordered.Skip(1).First()*ordered.Skip(2).First();
    Console.WriteLine($"PART 1 {result}");
}

// PART 2
{
    var ordered = from line in lines
                 select int.Parse(line) into number
                 group number by number into g
                 orderby g.Count() ascending
                 select g.Key;
    var result = ordered.First()*ordered.Skip(1).First()*ordered.Skip(2).First();
    Console.WriteLine($"PART 2 {result}");
}
