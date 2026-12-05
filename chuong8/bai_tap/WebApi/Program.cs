using WebApi.Models;

var builder = WebApplication.CreateBuilder(args);
builder.Services.AddScoped<SiteProvider>();
builder.Services.AddControllers();
var app = builder.Build();

//app.MapGet("/", () => "Hello World!");
app.UseStaticFiles();
app.MapControllers();
app.Run();
