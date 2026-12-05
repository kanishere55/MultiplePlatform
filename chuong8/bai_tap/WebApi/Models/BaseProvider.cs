using System.Data;
using Microsoft.Data.SqlClient;

namespace WebApi.Models;

public abstract class BaseProvider : IDisposable
{
    IDbConnection? connection;
    protected IConfiguration configuration;
    public BaseProvider(IConfiguration configuration)
    {
        this.configuration = configuration;
    }
    //Chỉ tạo kết nối khi cần dùng
    protected IDbConnection Connection => connection ??= new SqlConnection(configuration.GetConnectionString("Store"));

    public void Dispose()
    {
        if (connection != null)
        {
            Console.WriteLine("**********Connection Disposed**********");
            connection.Dispose();
        }
    }
}
