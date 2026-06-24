package com.tawcrm.dao;

import com.tawcrm.model.Employee;
import com.tawcrm.util.DBConnection;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

public class EmployeeDAO {

    public Employee login(String email, String password) {

        Employee employee = null;

        try {

            Connection conn =
                    DBConnection.getConnection();

            String sql =
                    "SELECT e.*,r.role_name " +
                    "FROM employees e " +
                    "JOIN roles r ON e.role_id=r.id " +
                    "WHERE e.email=? " +
                    "AND e.password=? " +
                    "AND e.status='ACTIVE'";

            PreparedStatement ps =
                    conn.prepareStatement(sql);

            ps.setString(1, email);
            ps.setString(2, password);

            ResultSet rs = ps.executeQuery();

            if(rs.next()) {

                employee = new Employee();

                employee.setId(
                        rs.getLong("id"));

                employee.setName(
                        rs.getString("name"));

                employee.setEmail(
                        rs.getString("email"));

                employee.setRole(
                        rs.getString("role_name"));
            }

        } catch(Exception e) {

            e.printStackTrace();
        }

        return employee;
    }
}