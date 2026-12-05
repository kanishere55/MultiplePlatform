using System.Data;
using Dapper;
using WebApi.Services;

namespace WebApi.Models;

public class MemberRepository : BaseRepository
{
    public MemberRepository(IDbConnection connection) : base(connection)
    {
    }

    public Member? GetMemberByEmail(string email)
    {
        string sql = "SELECT * FROM Member WHERE Email = @Email";
        return connection.QuerySingleOrDefault<Member>(sql, new { email });
    }

    public int Add(Member obj)
    {
        //Email đã có thì không thêm
        if (GetMemberByEmail(obj.Email) != null) return 0;
        obj.MemberId = Guid.NewGuid().ToString().Replace("-", string.Empty);
        //Băm mật khẩu trước khi lưu
        obj.Password = BCrypt.Net.BCrypt.HashPassword(obj.Password);
        string sql = "INSERT INTO Member (MemberId, Email, Password, FullName) VALUES (@MemberId, @Email, @Password, @FullName)";
        return connection.Execute(sql, obj);
    }

    public LoginResult Login(LoginModel obj, IConfiguration configuration)
    {
        Member? member = GetMemberByEmail(obj.Email);
        if (member != null)
        {
            if (BCrypt.Net.BCrypt.Verify(obj.Password, member.Password))
            {
                return new LoginResult
                {
                    Success = true,
                    Message = "Login Success",
                    Token = Helper.GenerateToken(member, configuration)
                };
            }
            return new LoginResult
            {
                Success = false,
                Message = "Password Invalid"
            };
        }
        return new LoginResult
        {
            Success = false,
            Message = "Email Invalid"
        };
    }
}
