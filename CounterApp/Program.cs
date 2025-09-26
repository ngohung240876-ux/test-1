// Enhanced Counter Application - Now with emojis! that counts from 1 to 1000
Console.WriteLine("Counting from 1 to 1000:");
Console.WriteLine();

for (int i = 1; i <= 1000; i++)
{
    Console.WriteLine($"Count: {i}");
    
    // Add milestone markers for better readability
    if (i % 100 == 0)
    {
        Console.WriteLine($"🎯 Reached milestone: {i}");
    }
    
    // Add special celebration for halfway point
    if (i == 500)
    {
        Console.WriteLine("🎉 Halfway there!");
    }
}

Console.WriteLine();
Console.WriteLine("✅ Counting complete!");
Console.WriteLine($"📊 Total count: 1000");
