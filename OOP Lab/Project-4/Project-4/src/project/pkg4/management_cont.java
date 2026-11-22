
package project.pkg4;

public class management_cont extends management_model {

    private String no, doc, pat, type, phone, serial, time, date;

    public boolean set_data(int no, String doc, String pat,
            String type, String phone, String serial,
            String time, String date) {

        this.no = no + "";
        this.doc = doc;
        this.pat = pat;
        this.type = type;
        this.phone = phone;
        this.serial = serial;
        this.time = time;
        this.date = date;

        return insert_data(no, doc, pat, type, phone,
                          serial, time, date);
    }

    public Object[] get_data() {

        return new Object[]{
            no, doc, pat, type, phone, serial, time, date
        };
    }

    /**
     *
     * @param id
     * @return
     */
    @Override
    public boolean delete_data(int id) {

    return super.delete_data(id);

}

}
