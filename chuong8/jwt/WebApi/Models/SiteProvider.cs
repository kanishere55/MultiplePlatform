namespace WebApi.Models;

public class SiteProvider : BaseProvider
{
    public SiteProvider(IConfiguration configuration) : base(configuration)
    {
    }

    //Fields
    CategoryRepository? category;
    MemberRepository? member;
    //Properties
    public CategoryRepository Category => category ??= new CategoryRepository(Connection);
    public MemberRepository Member => member ??= new MemberRepository(Connection);
}
