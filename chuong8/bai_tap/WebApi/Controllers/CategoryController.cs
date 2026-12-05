using Microsoft.AspNetCore.Mvc;
using WebApi.Models;

namespace WebApi.Controllers;

[ApiController, Route("api/[controller]")]
public class CategoryController : BaseController
{
    //GET api/category
    [HttpGet]
    public IEnumerable<Category> GetCategories()
    {
        return Provider.Category.GetCategories();
    }

    //GET api/category/1
    [HttpGet("{id}")]
    public Category? GetCategory(short id)
    {
        return Provider.Category.GetCategory(id);
    }

    //POST api/category
    [HttpPost]
    public int Add(Category obj)
    {
        return Provider.Category.Add(obj);
    }

    //PUT api/category
    [HttpPut]
    public int Edit(Category obj)
    {
        return Provider.Category.Edit(obj);
    }

    //DELETE api/category/1
    [HttpDelete("{id}")]
    public int Delete(short id)
    {
        return Provider.Category.Delete(id);
    }

    //GET api/category/search/top
    [HttpGet("search/{keyword}")]
    public IEnumerable<Category> Search(string keyword)
    {
        return Provider.Category.Search(keyword);
    }
}
