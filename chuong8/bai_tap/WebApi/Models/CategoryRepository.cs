using System.Data;
using Dapper;

namespace WebApi.Models;

public class CategoryRepository : BaseRepository
{
    public CategoryRepository(IDbConnection connection) : base(connection)
    {
    }

    public IEnumerable<Category> GetCategories()
    {
        return connection.Query<Category>("SELECT * FROM Category");
    }

    public Category? GetCategory(short id)
    {
        string sql = "SELECT * FROM Category WHERE CategoryId = @Id";
        return connection.QuerySingleOrDefault<Category>(sql, new { id });
    }

    public int Add(Category obj)
    {
        string sql = "INSERT INTO Category (CategoryName, Description) VALUES (@CategoryName, @Description)";
        return connection.Execute(sql, obj);
    }

    public int Edit(Category obj)
    {
        string sql = "UPDATE Category SET CategoryName = @CategoryName, Description = @Description WHERE CategoryId = @CategoryId";
        return connection.Execute(sql, obj);
    }

    public int Delete(short id)
    {
        string sql = "DELETE FROM Category WHERE CategoryId = @Id";
        return connection.Execute(sql, new { id });
    }

    public IEnumerable<Category> Search(string keyword)
    {
        string sql = "SELECT * FROM Category WHERE CategoryName LIKE @Keyword";
        return connection.Query<Category>(sql, new { keyword = $"%{keyword}%" });
    }
}
