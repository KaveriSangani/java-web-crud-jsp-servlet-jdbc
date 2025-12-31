package com.vcube.dao;

import java.sql.*;

public class AdminDAO {

    public static boolean login(String user, String pass) throws Exception {

        Class.forName("com.mysql.cj.jdbc.Driver");

        Connection con = DriverManager.getConnection(

            "jdbc:mysql://localhost:3306/studentdb",

            "root",

            "root"

        );

        PreparedStatement ps = con.prepareStatement(

            "SELECT * FROM admin WHERE username=? AND password=?"

        );

        ps.setString(1, user);

        ps.setString(2, pass);

        return ps.executeQuery().next();

    }

}