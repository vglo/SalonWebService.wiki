# Code Templates

This document has the templates that can be used across the project. The structure of the document is 

1. **Type 1**
> 1. Code
> 2. Description
> 3. Use case [Optional]

2. **Type 2**
> Link to online example or official documentation.

---

#### Service response message template

**Code**

```Java
/**
 * This class represents the default message format of all the web services.
 */
public class DefaultMessage<T>{
	// Response code of the service.
    private String responseCode;
    // Response message of the service.
	private String responseMessage;
    // Object template of the response.
	private T response;

	public String getResponseCode() {
		return this.responseCode;
	}

	public void setResponseCode(String responseCode) {
		this.responseCode = responseCode;
	}

	public String getResponseMessage() {
		return this.responseMessage;
	}

	public void setResponseMessage(String responseMessage) {
		this.responseMessage = responseMessage;
	}

	public T getResponse() {
		return this.response;
	}

	public void setResponse(T response) {
		this.response = response;
	}

	@Override
	public int hashCode() {
		final int prime = 31;
		int result = 1;
		result = prime * result + (this.responseCode == null ? 0 : this.responseCode.hashCode());
		result = prime * result + (this.responseMessage == null ? 0 : this.responseMessage.hashCode());
		return result;
	}

	@Override
	public boolean equals(Object obj) {
		if (this == obj)
			return true;
		if (obj == null)
			return false;
		if (this.getClass() != obj.getClass())
			return false;
		DefaultMessage other = (DefaultMessage) obj;
		if (this.responseCode == null) {
			if (other.responseCode != null)
				return false;
		} else if (!this.responseCode.equals(other.responseCode))
			return false;
		return true;
	}

}
```

**Description**
This template is used for the response from web service controller. [Check](#response-from-controller-using-defaultmessage) this template for use of `DefaultMessage` class.

---




#### Response from controller using DefaultMessage


**Code**

```Java

/**
* This is not actual code but a sample how DefaultMessage class is used for response of service.
*/

@RequestMapping(path = "/login", method = RequestMethod.POST, produces = { MediaType.APPLICATION_JSON_VALUE })
	@ApiOperation(value = "Used to login user.")
	public ResponseEntity<DefaultMessage<LoginResponse>> login(@RequestParam("username") String username,
			@RequestParam("password") String password) {
		

        /**
        * Code to check if user is authenticated or not.
        */
	
		DefaultMessage<LoginResponse> defaultMessage = new DefaultMessage<>();

                // Set the response code.
		defaultMessage.setResponseCode("1");
                // Set the response message
		defaultMessage.setResponseMessage("User authenticated successfully.");

                // Set the response for successful login.
		defaultMessage.setResponse(loginResponse);

        ResponseEntity<DefaultMessage<LoginResponse>> responseEntity = ResponseEntity.ok(defaultMessage);

		return responseEntity;
	}
```


**Description**
This code template describes the use of `DefaultMessage` class for response and `ResponseEntity` class for default http behaviour of service. The API documentation is managed by Swagger, follow [link](#swagger-configuration) for information.


---


#### Swagger Configuration

Please use this [link](https://dzone.com/articles/centralized-documentation-in-microservice-spring-b) for Swagger UI configuration for API documentation. 
Last Accessed: 11/02/2019 
