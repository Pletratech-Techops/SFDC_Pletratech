public class HelloDeploy {

    public static String getGreeting(String name) {
        String message = 'Hello, ' + name;
        if (name == 'Admin') {
            message = 'Welcome back, boss';
        }
        return message;
    }
}