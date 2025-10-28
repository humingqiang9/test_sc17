using Microsoft.AspNetCore.Mvc;

namespace WebApi.Controllers
{
    [ApiController]
    [Route("api/[controller]")]
    public class RandomlyNamedController : ControllerBase
    {
        private readonly ILogger<RandomlyNamedController> _logger;

        public RandomlyNamedController(ILogger<RandomlyNamedController> logger)
        {
            _logger = logger;
        }

        [HttpGet]
        public IActionResult Get()
        {
            return Ok(new { message = "Hello from the randomly named controller!", timestamp = DateTime.UtcNow });
        }

        [HttpGet("{id}")]
        public IActionResult Get(int id)
        {
            return Ok(new { id = id, message = $"Item {id} retrieved successfully" });
        }

        [HttpPost]
        public IActionResult Post([FromBody] object data)
        {
            _logger.LogInformation("POST endpoint called with data");
            return Ok(new { message = "Data received successfully", receivedAt = DateTime.UtcNow });
        }

        [HttpPut("{id}")]
        public IActionResult Put(int id, [FromBody] object data)
        {
            _logger.LogInformation($"PUT endpoint called for ID {id}");
            return Ok(new { message = $"Item {id} updated successfully", updatedAt = DateTime.UtcNow });
        }

        [HttpDelete("{id}")]
        public IActionResult Delete(int id)
        {
            _logger.LogInformation($"DELETE endpoint called for ID {id}");
            return Ok(new { message = $"Item {id} deleted successfully", deletedAt = DateTime.UtcNow });
        }
    }
}