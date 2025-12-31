package com.vcube.dao;

import java.sql.*;

import java.util.*;

import com.vcube.model.Student;

public class StudentDAO {

    private static Connection getConnection() throws Exception {

        Class.forName("com.mysql.cj.jdbc.Driver");

        return DriverManager.getConnection(

            "jdbc:mysql://localhost:3306/studentdb",

            "root",

            "root"

        );

    }

    public static int save(Student s) throws Exception {

        Connection con = getConnection();

        PreparedStatement ps = con.prepareStatement(

            "INSERT INTO students VALUES (?,?,?,?,?,?)"

        );

        ps.setString(1, s.getUsername());

        ps.setString(2, s.getPassword());

        ps.setString(3, s.getFirstname());

        ps.setString(4, s.getLastname());

        ps.setString(5, s.getMobile());

        ps.setString(6, s.getEmail());

        return ps.executeUpdate();

    }

    public static Student login(String user, String pass) throws Exception {

        Connection con = getConnection();

        PreparedStatement ps = con.prepareStatement(

            "SELECT * FROM students WHERE username=? AND password=?"

        );

        ps.setString(1, user);

        ps.setString(2, pass);

        ResultSet rs = ps.executeQuery();

        if (rs.next()) {

            Student s = new Student();

            s.setUsername(rs.getString("username"));

            s.setFirstname(rs.getString("firstname"));

            s.setLastname(rs.getString("lastname"));

            s.setMobile(rs.getString("mobile"));

            s.setEmail(rs.getString("email"));

            return s;

        }

        return null;

    }

    public static List<Student> getAll() throws Exception {

        List<Student> list = new ArrayList<>();

        Connection con = getConnection();

        ResultSet rs = con.prepareStatement("SELECT * FROM students").executeQuery();

        while (rs.next()) {

            Student s = new Student();

            s.setUsername(rs.getString("username"));

            s.setFirstname(rs.getString("firstname"));

            s.setLastname(rs.getString("lastname"));

            s.setMobile(rs.getString("mobile"));

            s.setEmail(rs.getString("email"));

            list.add(s);

        }

        return list;

    }

    public static int update(Student s) throws Exception {

        Connection con = getConnection();

        PreparedStatement ps = con.prepareStatement(

            "UPDATE students SET firstname=?, lastname=?, mobile=?, email=? WHERE username=?"

        );

        ps.setString(1, s.getFirstname());

        ps.setString(2, s.getLastname());

        ps.setString(3, s.getMobile());

        ps.setString(4, s.getEmail());

        ps.setString(5, s.getUsername());

        return ps.executeUpdate();

    }

    public static int delete(String username) throws Exception {

        Connection con = getConnection();

        PreparedStatement ps = con.prepareStatement(

            "DELETE FROM students WHERE username=?"

        );

        ps.setString(1, username);

        return ps.executeUpdate();

    }

    

    public static Student getByUsername(String username) throws Exception {

        Connection con = getConnection();

        PreparedStatement ps = con.prepareStatement(

            "SELECT * FROM students WHERE username=?"

        );

        ps.setString(1, username);

        ResultSet rs = ps.executeQuery();

        if (rs.next()) {

            Student s = new Student();

            s.setUsername(rs.getString("username"));

            s.setFirstname(rs.getString("firstname"));

            s.setLastname(rs.getString("lastname"));

            s.setMobile(rs.getString("mobile"));

            s.setEmail(rs.getString("email"));

            return s;

        }

        return null;

    }

}