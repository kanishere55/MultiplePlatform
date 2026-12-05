namespace WebApi.Models;

public class SiteProvider : BaseProvider
{
    public SiteProvider(IConfiguration configuration) : base(configuration)
    {
    }

    //Fields
    CategoryRepository? category;
    //Properties
    public CategoryRepository Category => category ??= new CategoryRepository(Connection);
}
