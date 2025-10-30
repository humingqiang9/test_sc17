import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RestController;
import org.springframework.web.bind.annotation.RequestMapping;

@RestController
@RequestMapping("/api")
public class SpringController_8392 {

    @GetMapping("/hello")
    public String getHello() {
        return "Hello from Spring Boot REST controller!";
    }
    
    @GetMapping("/greeting")
    public String getGreeting() {
        return "Greetings from the server!";
    }
}