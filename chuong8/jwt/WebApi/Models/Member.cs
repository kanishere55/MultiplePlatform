namespace WebApi.Models;

public class Member
{
    public string? MemberId { get; set; }
    public string Email { get; set; } = null!;
    public string Password { get; set; } = null!;
    public string FullName { get; set; } = null!;
}
