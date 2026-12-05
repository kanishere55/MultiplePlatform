using Microsoft.AspNetCore.Mvc;
using WebApi.Models;

namespace WebApi.Controllers;

[ApiController, Route("api/[controller]")]
public class AuthController : BaseController
{
    //POST api/auth/register
    [HttpPost("register")]
    public int Add(Member obj)
    {
        return Provider.Member.Add(obj);
    }

    //POST api/auth/login
    [HttpPost("login")]
    public LoginResult Login(LoginModel obj)
    {
        return Provider.Member.Login(obj, HttpContext.RequestServices.GetRequiredService<IConfiguration>());
    }
}
