package com.univ.daoimpl;
import java.sql.*;
import java.util.List;

import com.univ.dao.StudentDao;
import com.univ.pojo.Student;
public class StudentDaoImpl implements StudentDao {
   Connection con=null;
   public StudentDaoImpl()
   {
	   try
	   {
		   Class.forName("com.mysql.cj.jdbc.Driver");
		   con=DriverManager.getConnection("jdbc:mysql://localhost:3306/additing?user=root&password=Piyush@@0000");
	   }
	   catch(Exception e)
	   {
		   e.printStackTrace();
		   System.out.println("no jdbc ");
	   }
   }
	
	
	@Override
	public boolean addStudent(Student s) {
		try
		{
			PreparedStatement ps=con.prepareStatement("insert into addnow value(?,?,?,?)");
			 ps.setDouble(1,s.getId());
			 ps.setString(2,s.getName());
			 ps.setString(3,s.getCourse());
			 ps.setString(4,s.getSection());
			 int x=ps.executeUpdate();
			 if(x>0)
				 return true;
			 else
				 return false;
		}
		catch(Exception e)
		{
			e.printStackTrace();
		}
		return false;
		
	}

	@Override
	public boolean updateStudent(Student s) {
		try
		{
			PreparedStatement ps=con.prepareStatement("update addnow set name=?,course=?,section=? where id=?");
			 
			 ps.setString(1,s.getName());
			 ps.setString(2,s.getCourse());
			 ps.setString(3,s.getSection());
			 ps.setDouble(4,s.getId());
			 int x=ps.executeUpdate();
			 if(x>0)
				 return true;
			 else
				 return false;
		}
		catch(Exception e)
		{
			e.printStackTrace();
		}
		return false;
	}

	@Override
	public boolean deleteStudent(Student s) {
		try
		{
		PreparedStatement ps=con.prepareStatement("delete from addnow where id=?");
		 ps.setDouble(1,s.getId());
		 int x=ps.executeUpdate();
		 if(x>0)
			 return true;
		 else
			 return false;
	}
	catch(Exception e)
	{
		e.printStackTrace();
	}
	return false;
	}

	@Override
	public Student searchStudent(int id) {
		Student s= new Student();
		try
		{
			PreparedStatement ps=con.prepareStatement("select*from addnow where id=?");
			ps.setDouble(1, s.getId());
			ResultSet rs=ps.executeQuery();
			if(rs.next()==true)
			{
				s.setId(rs.getInt("id"));
				s.setName(rs.getString("name"));
				s.setCourse(rs.getString("course"));
				s.setSection(rs.getString("section"));
			}
		}
		catch(Exception e)
		{
			e.printStackTrace();
		}
		return s;
	}

	@Override
	public List<Student> getAllStudent() {
		// TODO Auto-generated method stub
		return null;
	}
 
}
