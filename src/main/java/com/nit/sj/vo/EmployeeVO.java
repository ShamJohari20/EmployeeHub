//EmployeeVO.java
package com.nit.sj.vo;



import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;
import lombok.NonNull;
import lombok.RequiredArgsConstructor;

@Data
@AllArgsConstructor
@NoArgsConstructor
@RequiredArgsConstructor
public class EmployeeVO {
	//Data Properties
	private Integer empno;
	@NonNull
	private  String ename;
	@NonNull
	private  String  eaddrs="hyd";
	@NonNull
	private  String desg;
	@NonNull
	private  Double salary;
	
	private  Double grossSalary;
	private  Double netSalary;
	
	

}
