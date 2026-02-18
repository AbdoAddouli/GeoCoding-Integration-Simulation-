public with sharing class CurrencyApiService {
    public static void getExchangeRates() {
    //Step 1: prepare the request
    HttpRequest req = new HttpRequest();
    //1.1 Set the endpoint URL for the API
    req.setEndpoint('https://open.er-api.com/v6/latest/USD');
    //1.2 Set the HTTP method and headers
    req.setHeader('content-type', 'application/json');
    req.setMethod('GET');
    //Step 2 : send the request
    Http http = new Http();
    try {
    HttpResponse res = http.send(req);
    //Step 3 : process the response
    String responseBody = res.getBody();
    Integer statusCode = res.getStatusCode();
    String status = res.getStatus();
    System.System.debug('Response from the Currency API: ' + responseBody);
    System.System.debug('Status Code: ' + statusCode);
    System.System.debug('Status: ' + status);
        
    } catch (Exception ex) { 
        if(calloutEx.getMessage().startsWith('system.CalloutException: Unauthorized Endpoint')){
            // Handle unauthorized endpoint error
        }
    } catch (System.CalloutException calloutEx) {
        if(calloutEx.getMessage().startsWith('system.CalloutException: Unauthorized Endpoint')){
            // Handle unauthorized endpoint error
        }
    }



    }
}