class Student {
    // 学生信息字段
    private String name;
    private int age;
    private String studentId;
    private double gpa;

    // 构造方法
    public Student(String name, int age, String studentId, double gpa) {
        this.name = name;
        this.age = age;
        this.studentId = studentId;
        this.gpa = gpa;
    }

    // Getter 和 Setter 方法
    public String getName() {
        return name;
    }

    public void setName(String name) {
        this.name = name;
    }

    public int getAge() {
        return age;
    }

    public void setAge(int age) {
        this.age = age;
    }

    public String getStudentId() {
        return studentId;
    }

    public void setStudentId(String studentId) {
        this.studentId = studentId;
    }

    public double getGpa() {
        return gpa;
    }

    public void setGpa(double gpa) {
        this.gpa = gpa;
    }

    // 显示学生信息的方法
    public void displayInfo() {
        System.out.println("学生信息:");
        System.out.println("姓名: " + name);
        System.out.println("年龄: " + age);
        System.out.println("学号: " + studentId);
        System.out.println("GPA: " + gpa);
    }

    // 判断是否达到荣誉学生标准 (GPA >= 3.5)
    public boolean isHonorStudent() {
        return gpa >= 3.5;
    }

    // 主方法用于测试
    public static void main(String[] args) {
        Student student1 = new Student("张三", 20, "2024001", 3.8);
        Student student2 = new Student("李四", 21, "2024002", 3.2);

        student1.displayInfo();
        System.out.println("是否为荣誉学生: " + student1.isHonorStudent());
        System.out.println();

        student2.displayInfo();
        System.out.println("是否为荣誉学生: " + student2.isHonorStudent());
    }
}
