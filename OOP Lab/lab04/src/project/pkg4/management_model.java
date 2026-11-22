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
    String pass = "";

    String sql = "INSERT INTO oop_4.appoinments VALUES (?, ?, ?, ?, ?, ?, ?, ?)";

    try (Connection cn = DriverManager.getConnection(url, user, pass);
         PreparedStatement pst = cn.prepareStatement(sql)) {

        pst.setInt(1, no);
        pst.setString(2, doc);
        pst.setString(3, pat);
        pst.setString(4, type);
        pst.setString(5, phone);
        pst.setString(6, serial);
        pst.setString(7, time);
        pst.setString(8, date);

        pst.executeUpdate();
        return true;

    } catch (SQLException e) {
        return false;
    }
}

   public boolean select_data(DefaultTableModel tableModel) {
    String url = "jdbc:mysql://localhost:3306/mysql";
    String user = "root";
    String pass = "";

    tableModel.setRowCount(0);

    String query = "SELECT * FROM oop_4.appoinments";

    try (Connection cn = DriverManager.getConnection(url, user, pass);
         Statement st = cn.createStatement();
         ResultSet rs = st.executeQuery(query)) {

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
        return true;
    } catch (SQLException e) {
        return false;
    }
}

    public boolean delete_data(int id) throws SQLException {

        String url = "jdbc:mysql://localhost:3306/mysql";
        String user = "root";
        String Pass = "";

        try {
            Connection cn = DriverManager.getConnection(url, user, Pass);
            Statement st = cn.createStatement();

            st.execute("DELETE FROM oop_4.appoinments WHERE no = " + id);

        } catch (SQLException e) {
            System.out.println(e);
        }
        return false;
    }

}
