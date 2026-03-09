package com.deloitte.dto;

import javax.validation.constraints.NotBlank;
import javax.validation.constraints.Pattern;
import javax.validation.constraints.Size;

import org.springframework.stereotype.Component;

@Component
public class SignUpDto {
	
	  @NotBlank(message = "Email is required")
	  @Pattern(regexp = "^[A-Za-z0-9+_.-]+@(.+)$", message = "Invalid email format")
	  private String email;

	  @NotBlank(message = "Password is required")
	  @Size(min = 8, message = "Password must be at least 8 characters")
	  @Pattern(
	      regexp = "^(?=.*[A-Za-z])(?=.*\\d).+$",
	      message = "Password must include letters and numbers"
	  )
	  private String password;

	  @NotBlank(message = "Role is required")
	  @Pattern(regexp = "ADMIN|USER", message = "Role must be Admin or User")
	  private String role;

	  public String getEmail() { 
		  return email; 
	  }
	  public void setEmail(String email) { 
		  this.email = email; 
	  }

	  public String getPassword() { 
		  return password; 
	  }
	  public void setPassword(String password) { 
		  this.password = password; 
	  }

	  public String getRole() { 
		  return role; 
	  }
	  public void setRole(String role) { 
		  this.role = role; 
	  }
	

}

