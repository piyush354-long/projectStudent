package com.univ.pojo;
public class Student {
     private int id;
     private String name;
     private String course;
     private String section;
     public Student()
     {
    	 super();
     }
	 public Student(int id, String name, String course, String section) {
		 super();
		this.id = id;
		this.name = name;
		this.course = course;
		this.section = section;
	 }
	 public int getId() {
		 return id;
	 }
	 public void setId(int id) {
		 this.id = id;
	 }
	 public String getName() {
		 return name;
	 }
	 public void setName(String name) {
		 this.name = name;
	 }
	 public String getCourse() {
		 return course;
	 }
	 public void setCourse(String course) {
		 this.course = course;
	 }
	 public String getSection() {
		 return section;
	 }
	 public void setSection(String section) {
		 this.section = section;
	 }
     
}
