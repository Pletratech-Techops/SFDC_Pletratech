@isTest
private class HelloDeployTest {

    @isTest
    static void testNormalName() {
        // Run the code
        String result = HelloDeploy.getGreeting('Sam');

        // Check the result
        System.assertEquals('Hello, Sam', result, 'Normal name should get a normal greeting');
    }

    @isTest
    static void testAdminName() {
        // Run the code
        String result = HelloDeploy.getGreeting('Admin');

        // Check the result
        System.assertEquals('Welcome back, boss', result, 'Admin should get the special greeting');
    }
}