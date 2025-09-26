// Counter program that counts from 1 to 100
Console.WriteLine("Counting from 1 to 100:");
Console.WriteLine();

for (int i = 1; i <= 100; i++)
{
    Console.WriteLine($"Count: {i}");
    
    // Add a small pause for better readability
    if (i % 10 == 0)
    {
        Console.WriteLine($"Reached milestone: {i}");
    }
}

Console.WriteLine();
Console.WriteLine("Counting complete!");
Console.WriteLine($"Total count: 100");
