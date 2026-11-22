package project.pkg4;

import java.sql.*;
import javax.swing.table.DefaultTableModel;

public class management_model {

//    private Connection cn;
//    private Statement st;
    public management_model() {

        String url = "jdbc:mysql://localhost:3306/mysql";
        String user = "root";
        String pass = "";

        try {
            Connection cn = DriverManager.getConnection(url, user, pass);
            Statement st = cn.createStatement();

            System.out.println("Database Connected Successfully!");

        } catch (SQLException e) {
            System.out.println("Database Connection Failed!");
        }
    }

    public boolean insert_data(int no, String doc, String pat,
            String type, String phone, String serial,
            String time, String date) {
        String url = "jdbc:mysql://localhost:3306/mysql";
        String user = "root";
        String Pass = "";
        try {
            Connection cn = DriverManager.getConnection(url, user, Pass);
            System.out.print(cn);
            Statement st = cn.createStatement();
            st.execute("INSERT INTO oop_4.appoinments VALUES ("
                    + no + ", "
                    + doc + ","
                    + pat + ", "
                    + type + ", "
                    + phone + ","
                    + serial + ","
                    + time + ", "
                    + date + ")");
            return true;
        } catch (SQLException e) {
            System.out.println(e);
            return false;
        }
//        String sql = "INSERT INTO oop_4.appoinments "
//                + "(no, doc, pat, phone, type, serial, time, Date) "
//                + "VALUES (?, ?, ?, ?, ?, ?, ?, ?)";
//
//        try {
//
//            if (cn == null) {
//                return false;
//            }
//
//            try (PreparedStatement pst = cn.prepareStatement(sql)) {
//                pst.setInt(1, no);
//                pst.setString(2, doc);
//                pst.setString(3, pat);
//                pst.setString(4, type);
//                pst.setString(5, phone);
//                pst.setString(6, serial);
//                pst.setString(7, time);
//                pst.setString(8, date);
//                
//                pst.executeUpdate();
//            }
//
//            System.out.println("Appointment Saved Successfully!");
//
//            return true;
//
//        } catch (SQLException e) {
//            System.out.println("Data Insertion Failed!");
//            return false;
//        }

    }

    public ResultSet select_data(DefaultTableModel tableModel) {

        String url = "jdbc:mysql://localhost:3306/mysql";
        String user = "root";
        String Pass = "";

        tableModel.setRowCount(0);

        try {
            Connection cn = DriverManager.getConnection(url, user, Pass);
            Statement st = cn.createStatement();
            ResultSet rs = st.executeQuery("SELECT * FROM oop_4.appoinments");

            while (rs.next()) {
                Object[] row = {
                    rs.getInt(1),
                    rs.getString(2),
                    rs.getString(3),
                    rs.getString(4),
                    rs.getString(5),
                    rs.getString(6),
                    rs.getString(7),
                    rs.getString(8)
                            
                };
                tableModel.addRow(row);
            }
        } catch (SQLException e) {
            System.out.println(e);
        }
        return null;
    }

    public boolean delete_data(int id) {

        String sql = "DELETE FROM oop_4.appoinments WHERE id = ?";
        String url = "jdbc:mysql://localhost:3306/mysql";
        String user = "root";
        String Pass = "";
        try {
            
            Connection cn = DriverManager.getConnection(url, user, Pass);
            Statement st = cn.createStatement();
            int result;
            try (PreparedStatement pst = cn.prepareStatement(sql)) {
                pst.setInt(1, id);
                result = pst.executeUpdate();
            }

            if (result > 0) {
                System.out.println("Appointment Deleted Successfully!");
                return true;
            } else {
                System.out.println("Appointment Not Found!");
                return false;
            }

        } catch (SQLException e) {

            System.out.println("Appointment Deletion Failed!");
            return false;
        }
    }

}
